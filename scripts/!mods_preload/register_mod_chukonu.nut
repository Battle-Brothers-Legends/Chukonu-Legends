::Mod_Chukonu <- {
	ID = "mod_chukonu",
	Name = "Chu-ko-nu",
	Version = "1.1.13"
};

::mods_registerMod(::Mod_Chukonu.ID, ::Mod_Chukonu.Version, ::Mod_Chukonu.Name);
::mods_queue(::Mod_Chukonu.ID, ">mod_msu, >mod_legends", function() {
	if ("MSU" in this.getroottable()) {
		::Mod_Chukonu.Mod <- ::MSU.Class.Mod(::Mod_Chukonu.ID, ::Mod_Chukonu.Version, ::Mod_Chukonu.Name);
		::Mod_Chukonu.Mod.Registry.addModSource(::MSU.System.Registry.ModSourceDomain.GitHub, "https://github.com/Battle-Brothers-Legends/Chukonu-Legends");
		::Mod_Chukonu.Mod.Registry.setUpdateSource(::MSU.System.Registry.ModSourceDomain.GitHub);
	}

	::include("mod_chukonu_hooks/load.nut");
});
