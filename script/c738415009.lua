-- Bandivolt Tawna
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.onsummon(c,id,0,CATEGORY_TOHAND,R.addtg(R.isray,LOCATION_DECK+LOCATION_GRAVE),R.addop(R.isray,LOCATION_DECK+LOCATION_GRAVE))
	R.sent(c,id,1,2,0,R.settraptg,R.settrapop)
end
