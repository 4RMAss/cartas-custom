-- Oathfallen Behemoth Wyvern
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	OC.proc(c,id,function(tp) return Duel.GetFieldGroupCount(tp,LOCATION_MZONE,0)<Duel.GetFieldGroupCount(tp,0,LOCATION_MZONE) end)
	OC.trig(c,id,EVENT_SPSUMMON_SUCCESS,function(e) return e:GetHandler():IsPreviousLocation(LOCATION_HAND) end,nil,function(e,tp) OC.add(tp,1) end,true)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
