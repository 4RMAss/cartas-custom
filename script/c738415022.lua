-- Bandivolt Crash y Aku Aku Invencibles
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.fusion(c,R.code(738415006),R.ism)
	R.entry(c,id,2)
	R.boost(c,500)
	R.standby(c,id,1)
	R.quick(c,id,2,CATEGORY_DESTROY,R.destg(aux.TRUE,LOCATION_ONFIELD),R.desop(aux.TRUE,LOCATION_ONFIELD),true)
end
