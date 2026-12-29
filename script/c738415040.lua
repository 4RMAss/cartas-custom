-- Bandivolt Komodo Joe
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.normal(c,id,0,CATEGORY_TOHAND,R.addtg(R.isfspell,LOCATION_DECK+LOCATION_GRAVE),R.addop(R.isfspell,LOCATION_DECK+LOCATION_GRAVE))
	R.sent(c,id,1,2,CATEGORY_SPECIAL_SUMMON,R.selftg,R.selfop)
end
