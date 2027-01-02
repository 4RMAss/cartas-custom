-- Oathfallen Whisperer
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	OC.trig(c,id,EVENT_SUMMON_SUCCESS,nil,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return OC.canadd(tp) end end,function(e,tp) OC.add(tp,1) end)
	OC.proc(c,id,function(tp) return #OC.cons(tp)>0 end)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
