this.chukonu_broad_head_bolts <- this.inherit("scripts/items/ammo/chukonu_bolts", {
	m = {},
	function create()
	{
		this.chukonu_bolts.create();
		this.m.Name = "Reservoirs of Broad Head Chu-ko-nu bolts";
		this.m.Description = "A bundle of bolt reservoirs with broad tips, designed for tearing flesh, but easily stopped by armor. Is automatically refilled after each battle if you have enough ammunition.";
		this.m.Icon = "ammo/chukonu_mag_broadhead_full.png";
		this.m.Value = 650;
		this.m.AddGenericSkill = true;
	}

	function getTooltip()
	{
		local result = this.chukonu_bolts.getTooltip();
		result.push({
			id = 7,
			type = "text",
			icon = "ui/icons/regular_damage.png",
			text = "[color=%positive%]+10%[/color] damage with a Chu-ko-nu"
		});
		result.push({
			id = 9,
			type = "text",
			icon = "ui/icons/armor_damage.png",
			text = "[color=%positive%]+20%[/color] damage to armor with a Chu-ko-nu"
		});
		result.push({
			id = 8,
			type = "text",
			icon = "ui/icons/direct_damage.png",
			text = "[color=%negative%]10%[/color] less of the damage ignores armor with a Chu-ko-nu"
		});
		return result;
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		local item = _skill.getItem();

		if (_skill.isAttack() && item != null && item.isItemType(this.Const.Items.ItemType.Weapon) && item.getAmmoID() == this.getID())
		{
			_properties.DamageDirectAdd -= 0.1;
			_properties.RangedDamageMult += 0.1;
			_properties.DamageArmorMult += 0.2;
		}
	}

});
