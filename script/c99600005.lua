-- Oathfallen Siren
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	OC.trig(c,id,EVENT_BE_MATERIAL,function(e,tp,eg,ep,ev,re,r) return r==REASON_SYNCHRO end,nil,function(e,tp) OC.add(tp,2) end,true)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
