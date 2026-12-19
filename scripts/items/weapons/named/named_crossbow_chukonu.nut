this.named_crossbow_chukonu <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {
		ClipMax = 4,
		Clip = 4
	},
	
	function create()
	{
		this.named_weapon.create();
		this.m.ID = "weapon.named_crossbow_chukonu";
		this.m.NameList = this.Const.Strings.CrossbowNames;
		this.m.Description = "Hailing from a foreign land far east, this crossbow can fire four bolts before reloading. Well balanced and with extraordinarily strong sinews, this weapon is truly the work of a master craftsman. Can fire 4 shots before reloading.";
		this.m.Categories = "Crossbow, Two-Handed";
		this.m.IconLarge = "weapons/ranged/chukonu_named_01.png";
		this.m.Icon = "weapons/ranged/chukonu_named_01_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Named | this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.RangedWeapon | this.Const.Items.ItemType.Defensive;
		this.m.EquipSound = this.Const.Sound.ArmorLeatherImpact;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = true;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_chukonu_named_01";
		this.m.Value = 3200;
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
		this.m.Ammo = 4;
		this.m.AmmoMax = 4;
		this.randomizeValues();
	}

	function getClip()
	{
		return this.m.Clip;
	}

	function isLoaded()
	{
		return this.getClip() > 0;
	}

	function canReload()
	{
		return this.m.Clip < this.m.ClipMax;
	}

	function setLoaded(_l)
	{
		this.modifyClip(this.m.ClipMax);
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

	function onEquip()
	{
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
		this.modifyClip(this.m.ClipMax);
	}


	// overwriting cause max ammo
	function randomizeValues () {
		if (this.m.BaseProperties.len() == 0) {
			this.m.BaseProperties.ConditionMax <- this.m.ConditionMax;
			this.m.BaseProperties.RegularDamage <- this.m.RegularDamage;
			this.m.BaseProperties.RegularDamageMax <- this.m.RegularDamageMax;
			this.m.BaseProperties.ArmorDamageMult <- this.m.ArmorDamageMult;
			this.m.BaseProperties.ChanceToHitHead <- this.m.ChanceToHitHead;
			this.m.BaseProperties.DirectDamageMult <- this.m.DirectDamageMult;
			this.m.BaseProperties.DirectDamageAdd <- this.m.DirectDamageAdd;
			this.m.BaseProperties.StaminaModifier <- this.m.StaminaModifier;
			this.m.BaseProperties.AdditionalAccuracy <- this.m.AdditionalAccuracy;
			this.m.BaseProperties.FatigueOnSkillUse <- this.m.FatigueOnSkillUse;
		}

		local ranges = ::Legends.Items.Named.randomizeRanges;

		if (this.m.ConditionMax > 1) {
			this.m.Condition = ::Math.round(this.m.Condition * ::Math.rand(ranges.Condition[0], ranges.Condition[1]) * 0.01) * 1.0;
			this.m.ConditionMax = this.m.Condition;
		}

		local available = [];
		available.push(function (_i) {
			local f = ::Math.rand(ranges.RegularDamage[0], ranges.RegularDamage[1]) * 0.01;
			_i.m.RegularDamage = ::Math.round(_i.m.RegularDamage * f);
			_i.m.RegularDamageMax = ::Math.round(_i.m.RegularDamageMax * f);
		});
		available.push(function (_i) {
			_i.m.ArmorDamageMult = _i.m.ArmorDamageMult + ::Math.rand(ranges.ArmorDamageMult[0], ranges.ArmorDamageMult[1]) * 0.01;
		});

		if (this.m.ChanceToHitHead > 0) {
			available.push(function (_i) {
				_i.m.ChanceToHitHead = _i.m.ChanceToHitHead + ::Math.rand(ranges.ChanceToHitHead[0], ranges.ChanceToHitHead[1]);
			});
		}

		available.push(function (_i) {
			_i.m.DirectDamageAdd = _i.m.DirectDamageAdd + ::Math.rand(ranges.DirectDamageAdd[0], ranges.DirectDamageAdd[1]) * 0.01;
		});

		if (this.m.StaminaModifier <= -10) {
			available.push(function (_i) {
				_i.m.StaminaModifier = ::Math.round(_i.m.StaminaModifier * ::Math.rand(ranges.StaminaModifier[0], ranges.StaminaModifier[1]) * 0.01);
			});
		}

		if (this.m.AdditionalAccuracy != 0 || this.isItemType(::Const.Items.ItemType.RangedWeapon)) {
			available.push(function (_i) {
				_i.m.AdditionalAccuracy = _i.m.AdditionalAccuracy + ::Math.rand(ranges.AdditionalAccuracy[0], ranges.AdditionalAccuracy[1]);
			});
		}

		available.push(function (_i) {
			_i.m.FatigueOnSkillUse = _i.m.FatigueOnSkillUse - ::Math.rand(ranges.FatigueOnSkillUse[0], ranges.FatigueOnSkillUse[1]);
		});

		if (this.m.PossibleEffects.len() > 0) {
			available.push(function (_i) {
				_i.m.PossibleEffectIdx = ::Math.rand(0, _i.m.PossibleEffects.len() - 1);
				_i.m.EffectChanceOrBonus = ::Math.rand(_i.m.EffectBounds[_i.m.PossibleEffectIdx][0], _i.m.EffectBounds[_i.m.PossibleEffectIdx][1]);
			});
		}

		for (local n = 2; n != 0 && available.len() != 0; n = --n) {
			local r = ::Math.rand(0, available.len() - 1);
			available[r](this);
			available.remove(r);
		}
	}

});

