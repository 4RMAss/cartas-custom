-- Proxy Señuelo Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local e=R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_ATTACK_ANNOUNCE,nil,CATEGORY_RECOVER,function(e,tp) return Duel.GetAttacker():IsControler(1-tp) and Duel.GetAttackTarget()==nil end,nil,nil,function(e,tp)
		local d=Effect.CreateEffect(e:GetHandler())
		d:SetType(EFFECT_TYPE_FIELD)
		d:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
		d:SetCode(EFFECT_AVOID_BATTLE_DAMAGE)
		d:SetTargetRange(1,0)
		d:SetValue(1)
		d:SetReset(RESET_PHASE+PHASE_DAMAGE)
		Duel.RegisterEffect(d,tp)
		Duel.Recover(tp,500,REASON_EFFECT)
	end)
	e:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH) c:RegisterEffect(e)
end
s.listed_series={0x7c3}
