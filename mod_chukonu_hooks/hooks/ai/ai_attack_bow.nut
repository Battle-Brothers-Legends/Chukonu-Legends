::mods_hookExactClass("ai/tactical/behaviors/ai_attack_bow", function(o) {
	o.m.PossibleSkills.extend([
		::Legends.Actives.getID(::Legends.Active.ChukonuShootBolt),
		::Legends.Actives.getID(::Legends.Active.ChukonuBurstBolt)
	]);
});
