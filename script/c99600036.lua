-- Oathfallen Shadow Veil
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	OC.act(c,EVENT_ATTACK_ANNOUNCE,function(e,tp) local a,t=Duel.GetAttacker(),Duel.GetAttackTarget() return a:IsControler(1-tp) and t and t:IsControler(tp) and OC.fmon(t) end,nil,function(e,tp)
		local t=Duel.GetAttackTarget()
		if t and t:IsRelateToBattle() then OC.give(e:GetHandler(),t,EFFECT_INDESTRUCTABLE_BATTLE,1,RESET_PHASE+PHASE_DAMAGE) end
		OC.player(e:GetHandler(),tp,EFFECT_AVOID_BATTLE_DAMAGE,nil,1,RESET_PHASE+PHASE_DAMAGE)
	end)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
