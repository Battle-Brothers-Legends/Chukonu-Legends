this.crossbow_chukonu <- this.inherit("scripts/items/weapons/weapon", {
	m = {
		ClipMax = 4,
		Clip = 4
	},
	
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.crossbow_chukonu";
		this.m.Name = "Chu-ko-nu";
		this.m.Description = "Hailing from a foreign land far east, this crossbow can fire four bolts before reloading.";
		this.m.Categories = "Crossbow, Two-Handed";
		this.m.IconLarge = "weapons/ranged/chukonu.png";
		this.m.Icon = "weapons/ranged/chukonu_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.RangedWeapon | this.Const.Items.ItemType.Defensive;
		this.m.EquipSound = this.Const.Sound.ArmorLeatherImpact;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = true;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_chukonu_01";
		this.m.Value = 1250;
		this.m.RangeMin = 1;
		this.m.RangeMax = 5;
		this.m.RangeIdeal = 5;
		this.m.StaminaModifier = -15;
		this.m.Condition = 56.0;
		this.m.ConditionMax = 56.0;
		this.m.RegularDamage = 30;
		this.m.RegularDamageMax = 50;
		this.m.ArmorDamageMult = 0.6;
		this.m.DirectDamageMult = 0.4;
		this.m.Clip = this.m.ClipMax;
	}

	function getClip()
	{
		return this.m.Clip;
	}

	function isLoaded()
	{
		return this.getClip() > 0;
	}

	function setLoaded(_l)
	{
		this.modifyClip(this.m.ClipMax);
	}

	function canReload()
	{
		return this.m.Clip < this.m.ClipMax;
	}

	function modifyClip(_amount)
	{
		this.m.Clip = this.Math.min(this.m.Clip + _amount, this.m.ClipMax);
	}

	function getAmmoID()
	{
		return "ammo.chukonu_bolts";
	}

	function getTooltip()
	{
		local result = this.weapon.getTooltip();

		if (!this.isLoaded())
		{
			result.push({
				id = 10,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%positive%]Must be reloaded before firing again[/color]"
			});
		}
		else if (this.canReload())
		{
			result.push({
				id = 10,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]%_clip% shots remaining before needing to reload[/color]",
				param = [["_clip", this.getClip()]]
			});
		}

		return result;
	}

	function onEquip() {
		this.weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.ChukonuShootBolt);
		::Legends.Actives.grant(this, ::Legends.Active.ChukonuBurstBolt);
		::Legends.Actives.grant(this, ::Legends.Active.ChukonuStrafingRun);
		::Legends.Actives.grant(this, ::Legends.Active.ChukonuReloadBolt);
		::Legends.Actives.grant(this, ::Legends.Active.LegendImprovisedStrike);
	}

	function onCombatFinished()
	{
		this.weapon.onCombatFinished();
		this.setLoaded(true);
	}

});

