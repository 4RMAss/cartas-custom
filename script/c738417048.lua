-- Escudo de Datos Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local e=R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_ATTACK_ANNOUNCE,nil,nil,function(e,tp) local t=Duel.GetAttackTarget() return Duel.GetAttacker():IsControler(1-tp) and t~=nil and t:IsControler(tp) and R.fmon(t) end,nil,nil,function(e,tp)
		local t=Duel.GetAttackTarget()
		if not (t and t:IsRelateToBattle()) then return end
		R.temp(e:GetHandler(),t,EFFECT_INDESTRUCTABLE_BATTLE,1,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_DAMAGE)
		local d=Effect.CreateEffect(e:GetHandler())
		d:SetType(EFFECT_TYPE_FIELD)
		d:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
		d:SetCode(EFFECT_AVOID_BATTLE_DAMAGE)
		d:SetTargetRange(1,0)
		d:SetValue(1)
		d:SetReset(RESET_PHASE+PHASE_DAMAGE)
		Duel.RegisterEffect(d,tp)
	end)
	e:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH) c:RegisterEffect(e)
end
s.listed_series={0x7c3}
