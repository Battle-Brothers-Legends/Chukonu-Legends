::mods_registerMod("mod_chukonu", 1.11, "Chu-ko-nu");
::mods_queue("mod_chukonu", ">mod_legends", function() {
	::include("mod_chukonu_hooks/load.nut");
});
