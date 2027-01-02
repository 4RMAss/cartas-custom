-- Oathfallen Tempter
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	OC.proc(c,id,function(tp) return OC.has(tp,OC.fmon,LOCATION_MZONE,nil) end)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
