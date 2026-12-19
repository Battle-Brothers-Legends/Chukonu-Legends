::mods_hookExactClass("ai/tactical/behaviors/ai_engage_ranged", function(o) {
	o.m.PossibleSkills.extend([
		::Legends.Actives.getID(::Legends.Active.ChukonuShootBolt),
		::Legends.Actives.getID(::Legends.Active.ChukonuBurstBolt)
	]);
});
