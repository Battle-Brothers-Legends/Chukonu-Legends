this.chukonu_armor_piercing_bolts <- this.inherit("scripts/items/ammo/chukonu_bolts", {
	m = {},
	function create()
	{
		this.chukonu_bolts.create();
		this.m.Name = "Reservoirs of Armor Piercing Chu-ko-nu bolts";
		this.m.Description = "A bundle of bolt reservoirs with thin piercing tips, designed for piercing armor, but doing less damage to flesh. Is automatically refilled after each battle if you have enough ammunition.";
		this.m.Icon = "ammo/chukonu_mag_piercing_full.png";
		this.m.Value = 650;
		this.m.AddGenericSkill = true;
	}

	function getTooltip()
	{
		local result = this.chukonu_bolts.getTooltip();
		result.push({
			id = 7,
			type = "text",
			icon = "ui/icons/direct_damage.png",
			text = "An additional [color=%positive%]20%[/color] of damage ignores armor with a Chu-ko-nu"
		});
		result.push({
			id = 8,
			type = "text",
			icon = "ui/icons/regular_damage.png",
			text = "[color=%negative%]-25%[/color] damage with a Chu-ko-nu"
		});
		return result;
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		local item = _skill.getItem();

		if (_skill.isAttack() && item != null && item.isItemType(this.Const.Items.ItemType.Weapon) && item.getAmmoID() == this.getID())
		{
			_properties.DamageDirectAdd += 0.2;
			_properties.RangedDamageMult -= 0.25;
		}
	}

});
