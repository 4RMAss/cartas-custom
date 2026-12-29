-- Bandivolt Súper Rayo
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.superray(c,id)
	R.sent(c,id,1,1,CATEGORY_TOHAND,R.addtg(R.ismask,LOCATION_GRAVE),R.addop(R.ismask,LOCATION_GRAVE))
end
