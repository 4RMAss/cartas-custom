-- Bandivolt Penta Penguin
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.sent(c,id,0,1,CATEGORY_TOHAND,R.addtg(R.isfspell,LOCATION_DECK+LOCATION_GRAVE),R.addop(R.isfspell,LOCATION_DECK+LOCATION_GRAVE))
end
