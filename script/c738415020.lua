-- Bandivolt Crash Jetboard
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.fusion(c,R.isr,R.isr)
	R.onfusion(c,id,0,CATEGORY_TOHAND,R.addtg(aux.TRUE,LOCATION_GRAVE),R.addop(aux.TRUE,LOCATION_GRAVE))
	R.ign(c,id,1,CATEGORY_DECKDES+CATEGORY_COUNTER,R.milltg(2),R.millcounter)
end
