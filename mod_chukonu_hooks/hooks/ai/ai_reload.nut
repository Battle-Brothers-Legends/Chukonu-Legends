::mods_hookExactClass("ai/tactical/behaviors/ai_reload", function(o) 
{
	o.m.PossibleSkills.extend([
		::Legends.Actives.getID(::Legends.Active.ChukonuReloadBolt)
	]);
});
