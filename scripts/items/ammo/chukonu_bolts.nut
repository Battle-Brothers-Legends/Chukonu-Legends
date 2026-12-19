this.chukonu_bolts <- this.inherit("scripts/items/ammo/ammo", {
	m = {},
	function create()
	{
		this.ammo.create();
		this.m.ID = "ammo.chukonu_bolts";
		this.m.Name = "Reservoirs of Chu-ko-nu bolts";
		this.m.Description = "A bundle of bolt reservoirs, required to use Chu-ko-nu crossbows. Is automatically refilled after each battle if you have enough ammunition.";
		this.m.Icon = "ammo/chukonu_mag_full.png";
		this.m.IconEmpty = "ammo/chukonu_mag_empty.png";
		this.m.SlotType = this.Const.ItemSlot.Ammo;
		this.m.ItemType = this.Const.Items.ItemType.Ammo;
		this.m.AmmoType = this.Const.Items.AmmoType.ChukonuBolts;
		this.m.ShowOnCharacter = true;
		this.m.ShowQuiver = true;
		this.m.Sprite = "bust_quiver_01";
		this.m.Value = 75;
		this.m.Ammo = 3;
		this.m.AmmoMax = 3;
		this.m.AmmoCost = 4;
		this.m.IsDroppedAsLoot = true;
	}

	function getTooltip()
	{
		local result = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			}
		];

		if (this.getIconLarge() != null)
		{
			result.push({
				id = 3,
				type = "image",
				image = this.getIconLarge(),
				isLarge = true
			});
		}
		else
		{
			result.push({
				id = 3,
				type = "image",
				image = this.getIcon()
			});
		}

		result.push({
			id = 66,
			type = "text",
			text = this.getValueString()
		});

		if (this.m.Ammo != 0)
		{
			result.push({
				id = 6,
				type = "text",
				icon = "ui/icons/ammo.png",
				text = "Contains [color=%positive%]%_ammo%[/color] Chu-ko-nu bolts",
				param = [["_ammo", this.m.Ammo]]
			});
		}
		else
		{
			result.push({
				id = 6,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%positive%]Is empty and useless[/color]"
			});
		}

		return result;
	}

});

