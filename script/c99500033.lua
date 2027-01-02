-- Seraph Choir Aegis
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.act(c,EVENT_ATTACK_ANNOUNCE,function(e,tp)
		local t=Duel.GetAttackTarget()
		return Duel.GetAttacker():IsControler(1-tp) and t and t:IsControler(tp) and SC.fmon(t)
	end,nil,function(e,tp)
		local t=Duel.GetAttackTarget()
		if t and t:IsRelateToBattle() then SC.give(e:GetHandler(),t,EFFECT_INDESTRUCTABLE_BATTLE,1,RESET_PHASE+PHASE_DAMAGE) end
		SC.player(e:GetHandler(),tp,EFFECT_AVOID_BATTLE_DAMAGE,nil,1,RESET_PHASE+PHASE_DAMAGE)
	end)
	SC.flush()
end
s.listed_series={SC.SET}
