::mods_hookExactClass("entity/world/settlements/buildings/fletcher_building", function (o) {
	local getDefaultShopList = o.getDefaultShopList;
	o.getDefaultShopList = function () {
		local item = @(r, p, s) {
			R = r,
			P = p,
			S = s
		}
		local list = getDefaultShopList();
		list.extend([
			item(70, 1.0, "ammo/chukonu_bolts"),
			item(70, 1.0, "ammo/chukonu_bolts"),
			item(40, 1.0, "ammo/chukonu_armor_piercing_bolts"),
			item(40, 1.0, "ammo/chukonu_broad_head_bolts"),
			item(30, 1.0, "weapons/crossbow_chukonu"),
			item(30, 1.0, "weapons/crossbow_chukonu")
		]);
		return list;
	}
});
