::mods_hookExactClass("entity/tactical/enemies/bandit_marksman", function(o) {
	local assignRandomEquipment = o.assignRandomEquipment;
	o.assignRandomEquipment = function() {
		assignRandomEquipment();
		local r = ::Math.rand(1, 7);

		if (r == 1) {
			this.m.Items.equip(this.new("scripts/items/weapons/short_bow"));
			this.m.Items.equip(this.new("scripts/items/ammo/quiver_of_arrows"));
		}
		else if (r == 2) {
			this.m.Items.equip(this.new("scripts/items/weapons/hunting_bow"));
			this.m.Items.equip(this.new("scripts/items/ammo/quiver_of_arrows"));
		}
		else if (r == 3) {
			this.m.Items.equip(this.new("scripts/items/weapons/crossbow"));
			this.m.Items.equip(this.new("scripts/items/ammo/quiver_of_bolts"));
		}
		else if (r == 4) {
			this.m.Items.equip(this.new("scripts/items/weapons/light_crossbow"));
			this.m.Items.equip(this.new("scripts/items/ammo/quiver_of_bolts"));
		}
		else if (r == 5) {
			this.m.Items.equip(this.new("scripts/items/weapons/legend_sturdy_sling"));
		}
		else if (r == 6) {
			this.m.Items.equip(this.new("scripts/items/weapons/staff_sling"));
		}
		else if (r == 7) {
			this.m.Items.equip(this.new("scripts/items/weapons/crossbow_chukonu"));
			this.m.Items.equip(this.new("scripts/items/ammo/chukonu_bolts"));
		}
	}
});
