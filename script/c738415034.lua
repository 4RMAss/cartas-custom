-- Bandivolt Cortex Vortex
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.fusion(c,R.isr,R.isr,R.isr)
	R.onfusion(c,id,0,CATEGORY_DESTROY,R.nuketg,R.nukeop)
	R.standby(c,id,1)
	R.quick(c,id,2,CATEGORY_REMOVE,R.rmtg,R.rmop,true)
end
