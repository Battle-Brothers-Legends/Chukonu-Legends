this.chukonu_shoot_bolt_skill <- this.inherit("scripts/skills/actives/shoot_bolt", {
	m = {
		AdditionalAccuracy = 0,
		AdditionalHitChance = 0
	},
	function create() {
		this.shoot_bolt.create();
		::Legends.Actives.onCreate(this, ::Legends.Active.ChukonuShootBolt);
		this.m.Description = "A quick pull of the trigger to loose a bolt. Must be reloaded if the reservoir is spent to be able to fire again.";
		this.m.FatigueCost = 10;
		this.m.HitChanceBonus = 15;
	}

	function getTooltip()
	{
		local ret = this.getDefaultTooltip();
		local clip = this.getItem().getClip();

		if (clip < 1) {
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

	function getAmmo() {
		local item = this.getContainer().getActor().getItems().getItemAtSlot(this.Const.ItemSlot.Ammo);

		if (item == null) {
			return 0;
		}

		if (item.getAmmoType() == this.Const.Items.AmmoType.ChukonuBolts) {
			return item.getAmmo();
		}
	}

	function onAfterUpdate( _properties ) {
		this.m.FatigueCostMult = _properties.IsSpecializedInCrossbows ? this.Const.Combat.WeaponSpecFatigueMult : 1.0;
		this.m.DirectDamageMult = _properties.IsSpecializedInCrossbows ? 0.6 : 0.5;
	}

	function onUse( _user, _targetTile ) {
		local ret = this.attackEntity(_user, _targetTile.getEntity());
		this.getItem().modifyClip(-1);
		return ret;
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties ) {
		if (_skill != this && _skill.getID() != ::Legends.Actives.getID(::Legends.Active.LegendStrafingRun))
			return;

		if (::Legends.S.isEntityNullOrDead(_targetEntity))
			return;

		local bonus = this.m.Item.getAdditionalAccuracy();
		if (_skill == this) {
			_properties.RangedSkill += this.addHitChanceBonus(bonus);
		} else {
			bonus += this.getBaseValue("HitChanceBonus");
			_skill.m.HitChanceBonus += bonus;
			_properties.RangedSkill += bonus;
		}
		_properties.HitChanceAdditionalWithEachTile -= 3;
	}
});

