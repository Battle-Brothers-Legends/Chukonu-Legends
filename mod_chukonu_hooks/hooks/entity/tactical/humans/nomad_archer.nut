::mods_hookExactClass("entity/tactical/humans/nomad_archer", function (o) {
	local assignRandomEquipment = o.assignRandomEquipment;
	o.assignRandomEquipment = function() {
		assignRandomEquipment();
		local weapons = [
			[
				"weapons/oriental/composite_bow",
				"ammo/quiver_of_arrows"
			],
			[
				"weapons/oriental/composite_bow",
				"ammo/quiver_of_arrows"
			],
			[
				"weapons/crossbow_chukonu",
				"scripts/items/ammo/chukonu_bolts"
			]

		];
		local n = this.Math.rand(0, weapons.len() - 1);
		foreach( w in weapons[n] ) {
			this.m.Items.equip(this.new("scripts/items/" + w));
		}
	}

	local onInit = o.onInit;
	o.onInit = function() {
		onInit();
		local b = this.m.BaseProperties;
		b.IsSpecializedInCrossbows = true;
	}
});
