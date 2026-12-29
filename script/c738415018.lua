-- Bandivolt Caja Nitro
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.trap(c,id,CATEGORY_DESTROY,R.destg(aux.TRUE,LOCATION_ONFIELD),R.desop(aux.TRUE,LOCATION_ONFIELD))
end
