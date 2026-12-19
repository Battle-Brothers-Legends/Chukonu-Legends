this.chukonu_strafing_run_skill <- this.inherit("scripts/skills/actives/legend_strafing_run_skill", {
	m = {
		PossibleSkills = [
			::Legends.Active.ChukonuShootBolt
		],
	},
	function create() {
		this.legend_strafing_run_skill.create();
		::Legends.Actives.onCreate(this, ::Legends.Active.ChukonuStrafingRun);
	}

	function getTooltip() {
		local tooltip = this.getDefaultTooltip();
		local clip = this.getItem().getClip();

		if (clip < 1) {
			tooltip.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Must be reloaded before firing again[/color]"
			});
		}
		else {
			tooltip.push({
				id = 9,
				type = "text",
				icon = "ui/icons/ammo.png",
				text = "Has [color=%positive%]%_clip%[/color] bolts currently loaded",
				param = [["_clip", clip]]
			});
		}

		local ammo = this.getAmmo();

		if (ammo > 0) {
			tooltip.push({
				id = 9,
				type = "text",
				icon = "ui/icons/ammo.png",
				text = "Has [color=%positive%]%_ammo%[/color] reservoirs left",
				param = [["_ammo", ammo]]
			});
		}
		else {
			tooltip.push({
				id = 10,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Needs a non-empty reservoir equipped[/color]"
			});
		}

		if (this.getContainer().hasPerk(::Legends.Perk.LegendBallistics)) {
			tooltip.push({
				id = 6,
				type = "text",
				icon = "ui/icons/direct_damage.png",
				text = "[color=%positive%]+5%[/color] of any damage ignores armor ([color=%positive%]+20%[/color] when attacking a target at distance of 3 tiles or less)"
			});
		}

		if (this.getContainer().getActor().isEngagedInMelee()) {
			tooltip.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Can not be used because this character is engaged in melee[/color]"
			});
		}

		return tooltip;
	}

	function getAmmo() {
		return this.getItem().getClip();
	}
});