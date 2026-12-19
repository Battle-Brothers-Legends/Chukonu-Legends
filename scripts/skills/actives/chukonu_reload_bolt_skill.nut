this.chukonu_reload_bolt_skill <- this.inherit("scripts/skills/actives/reload_bolt", {
	m = {},
	
	function create() {
		this.reload_bolt.create();
		::Legends.Actives.onCreate(this, ::Legends.Active.ChukonuReloadBolt);
		this.m.Description = "Ready another reservoir of bolts to be fired. Can not be used while engaged in melee.";
		this.m.ActionPointCost = 9;
		this.m.FatigueCost = 20;
	}

	function getTooltip() {
		local p = this.getContainer().getActor().getCurrentProperties();
		local ret = [{
			id = 1,
			type = "title",
			text = this.getName()
		},
		{
			id = 2,
			type = "description",
			text = this.getDescription()
		},
		{
			id = 3,
			type = "text",
			text = this.getCostString()
		}];
		local ammo = this.getAmmo();

		if (ammo > 0) {
			ret.push({
				id = 4,
				type = "text",
				icon = "ui/icons/ammo.png",
				text = "Has [color=%positive%]%_ammo%[/color] bolts left",
				param = [["_ammo", ammo]]
			});
		}
		else {
			ret.push({
				id = 4,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Needs a non-empty reservoir of bolts equipped[/color]"
			});
		}

		if (this.Tactical.isActive() && this.getContainer().getActor().getTile().hasZoneOfControlOtherThan(this.getContainer().getActor().getAlliedFactions())) {
			ret.push({
				id = 5,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Can not be used because this character is engaged in melee[/color]"
			});
		}

		return ret;
	}

	function onAfterUpdate (_properties) {
		this.m.FatigueCostMult = 1.0;
		if (_properties.IsSpecializedInCrossbows) {
			this.m.ActionPointCost -= 3;
			this.m.FatigueCost = ::Const.Combat.WeaponSpecFatigueMult;
		}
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

	function onUse( _user, _targetTile ) {
		this.consumeAmmo();
		this.getItem().setLoaded(true);
		this.m.FreeReload = false;
		return true;
	}
});
