-- Bandivolt Crash y Polar
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.fusion(c,R.code(738415010),R.isr)
	R.direct(c)
	R.ign(c,id,0,CATEGORY_TOHAND,R.addtg(aux.TRUE,LOCATION_GRAVE),R.addop(aux.TRUE,LOCATION_GRAVE))
end
