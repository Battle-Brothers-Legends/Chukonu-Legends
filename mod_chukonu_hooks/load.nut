foreach (file in ::IO.enumerateFiles("mod_chukonu_hooks/config"))
{
	::include(file);
}

foreach (file in ::IO.enumerateFiles("mod_chukonu_hooks/hooks"))
{
	::include(file);
}