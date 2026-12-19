this.chukonu_burst_bolt_skill <- this.inherit("scripts/skills/actives/shoot_bolt", {
	m = {
		AdditionalAccuracy = 0,
		AdditionalHitChance = 0
	},
	function create() {
		this.shoot_bolt.create();
		::Legends.Actives.onCreate(this, ::Legends.Active.ChukonuBurstBolt);
		this.m.Description = "Hold the trigger and empty the entire reservoir into your enemy. Requires a fresh reservoir to fire and will use all 4 ammo from the reservoir.";
		this.m.KilledString = "Pin cushioned";
		this.m.ActionPointCost = 9;
		this.m.FatigueCost = 25;
		this.m.HitChanceBonus = -20;
	}

	function getTooltip() {
		local ret = this.getDefaultTooltip();
		local clip = this.getItem().getClip();

		if (clip < 4) {
			ret.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Must be reloaded before firing again[/color]"
			});
		}
		else {
			ret.push({
				id = 9,
				type = "text",
				icon = "ui/icons/ammo.png",
				text = "Has [color=%positive%]%_clip%[/color] bolts currently loaded",
				param = [["_clip", clip]]
			});
		}

		local ammo = this.getAmmo();

		if (ammo > 0) {
			ret.push({
				id = 9,
				type = "text",
				icon = "ui/icons/ammo.png",
				text = "Has [color=%positive%]%_ammo%[/color] reservoirs left",
				param = [["_ammo", ammo]]
			});
		}
		else {
			ret.push({
				id = 10,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Needs a non-empty reservoir equipped[/color]"
			});
		}

		if (this.getContainer().hasPerk(::Legends.Perk.LegendBallistics)) {
			ret.push({
				id = 6,
				type = "text",
				icon = "ui/icons/direct_damage.png",
				text = "[color=%positive%]+5%[/color] of any damage ignores armor ([color=%positive%]+20%[/color] when attacking a target at distance of 3 tiles or less)"
			});
		}

		return ret;
	}

	function isUsable() {
		return this.skill.isUsable() && this.getItem().isLoaded() && this.getItem().getClip() == 4;
	}

	function getAmmo() {
		return this.getItem().getClip();
	}

	function onAfterUpdate( _properties ) {
		this.m.FatigueCostMult = _properties.IsSpecializedInCrossbows ? this.Const.Combat.WeaponSpecFatigueMult : 1.0;
		this.m.DirectDamageMult = _properties.IsSpecializedInCrossbows ? 0.5 : 0.4;
		if (this.getContainer().hasPerk(::Legends.Perk.LegendBarrage)) {
			this.m.ActionPointCost -= 3
		}
	}

	function onUse( _user, _targetTile ) {
		local target = _targetTile.getEntity();
		this.attackEntity(_user, target); // first attack
		this.m.IsDoingAttackMove = false;
		this.getContainer().setBusy(true);
		this.Time.scheduleEvent(this.TimeUnit.Virtual, 100, function ( _skill ) {
			if (target.isAlive())
			{
				_skill.attackEntity(_user, target); // 2
			}
		}.bindenv(this), this);

		this.Time.scheduleEvent(this.TimeUnit.Virtual, 200, function ( _skill ) {
			if (target.isAlive())
			{
				_skill.attackEntity(_user, target); // 3
			}

			_skill.getContainer().setBusy(false);
		}.bindenv(this), this);
		this.Time.scheduleEvent(this.TimeUnit.Virtual, 300, function ( _skill ) {
			if (target.isAlive())
			{
				_skill.attackEntity(_user, target); // 4
			}

			_skill.m.IsDoingAttackMove = true;
			_skill.getContainer().setBusy(false);
		}.bindenv(this), this);
		this.getItem().modifyClip(-4);
		return true;
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties ) {
		if (_skill == this) {	
			_properties.DamageTooltipMinMult *= 4.0;
			_properties.DamageTooltipMaxMult *= 4.0;
			local bonus = this.m.Item.getAdditionalAccuracy();
			_properties.RangedSkill += this.addHitChanceBonus(bonus);
		
			_properties.HitChanceAdditionalWithEachTile -= 5;
			if (this.getContainer().hasPerk(::Legends.Perk.LegendBarrage)) {
				_properties.RangedSkill += this.addHitChanceBonus(20);
			}
		}
	}
});
