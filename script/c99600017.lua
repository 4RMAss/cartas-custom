-- Oathfallen Raven
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	OC.proc(c,id,function(tp) return OC.has(tp,OC.synset,LOCATION_MZONE,nil) end)
	OC.trig(c,id,EVENT_BATTLE_DESTROYED,nil,nil,function(e,tp) OC.player(e:GetHandler(),tp,EFFECT_AVOID_BATTLE_DAMAGE,nil,1,RESET_PHASE+PHASE_END) end,true)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
