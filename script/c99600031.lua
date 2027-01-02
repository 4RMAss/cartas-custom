-- Oathfallen Broken Promise
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	OC.act(c,EVENT_ATTACK_ANNOUNCE,function(e,tp) local a,t=Duel.GetAttacker(),Duel.GetAttackTarget() return a:IsControler(1-tp) and true end,nil,function(e,tp) if Duel.NegateAttack() then OC.add(tp,1) end end)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
