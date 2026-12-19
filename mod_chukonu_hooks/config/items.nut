::Const.Items.NamedRangedWeapons.push("weapons/named/named_crossbow_chukonu");
::Const.Items.addNewAmmoType("ChukonuBolts", "Chukonu Bolts");

::Legends.Active.ChukonuShootBolt <- {
	Name = "Shoot Bolt",
	Icon = "skills/chukonu_active_shot.png",
	IconDisabled = "skills/chukonu_active_shot_sw.png",
	Overlay = "active_17"
};
::Legends.Active.ChukonuBurstBolt <- {
	Name = "Multi-Shot",
	Icon = "skills/chukonu_active_multishot.png",
	IconDisabled = "skills/chukonu_active_multishot_sw.png",
	Overlay = "active_17"
};
::Legends.Active.ChukonuReloadBolt <- {
	Name = "Reload Reservoir",
	Icon = "skills/chukonu_active_reload.png",
	IconDisabled = "skills/chukonu_active_reload_sw.png",
	Overlay = "active_16"
};
::Legends.Active.ChukonuStrafingRun <- {
	Name = "Strafing Run",
	Icon = "skills/legend_strafing_run.png",
	IconDisabled = "skills/legend_strafing_run_bw.png",
	Overlay = "legend_strafing_run"
};
::Legends.Actives.addActiveDefObjects({
	ChukonuShootBolt = ::Legends.Active.ChukonuShootBolt,
	ChukonuBurstBolt = ::Legends.Active.ChukonuBurstBolt,
	ChukonuReloadBolt = ::Legends.Active.ChukonuReloadBolt,
	ChukonuStrafingRun = ::Legends.Active.ChukonuStrafingRun
});

::Const.Strings.PerkDescription.SpecCrossbow <- @"
Master crossbows and firearms, and learn where to aim best.

[color=%passive%][u]Passive:[/u][/color]
• Skills build up [color=%negative%]25%[/color] less Fatigue.

• An additional [color=%positive%]10%[/color] of damage inflicted with crossbows ignores armor.

• Handgonnes and Chu-ko-nus now require [color=%negative%]6[/color] Action Points to reload and can be fired every turn instead of every other turn.
";
::Const.Perks.PerkDefObjects[::Legends.Perk.SpecCrossbow].Tooltip = ::Const.Strings.PerkDescription.SpecCrossbow;

::Const.Strings.PerkDescription.LegendBarrage <- @"
Make them fight in the shade.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Sling Stone[/color] will now [color=%status%]Debilitate[/color] on headshots, [color=%status%]Baffle[/color] on body shots and ignore shield bonuses.

• [color=%skill%]Fire Handgonne[/color] will apply [color=%status%]Shellshocked[/color] on headshots.

• [color=%skill%]Sling Heavy Stone[/color] will stun on headshots.

• [color=%skill%]Volley[/color] will fire an additional shot.

• [color=%skill%]Shoot Bolt[/color], [color=%skill%]Piercing Bolt[/color] and [color=%skill%]Shoot Stake[/color] headshots reduces the cost of [color=%skill%]Reload Bolt[/color] to [color=%negative%]0[/color] AP and [color=%negative%]10[/color] Fatigue.

• [color=%skill%]Multi-Shot[/color] gains [color=%positive%]20%[/color] hitchance now require [color=%negative%]6[/color] Action Points.
";
::Const.Perks.PerkDefObjects[::Legends.Perk.LegendBarrage].Tooltip = ::Const.Strings.PerkDescription.LegendBarrage;
