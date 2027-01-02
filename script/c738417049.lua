-- Bucle Infinito Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local e=R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_ATTACK_ANNOUNCE,nil,CATEGORY_POSITION,function(e,tp) return Duel.GetAttacker():IsControler(1-tp) and R.has(tp,R.fmon) end,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		local a=Duel.GetAttacker()
		if chk==0 then return a:IsAttackPos() and a:IsCanChangePosition() end
		Duel.SetTargetCard(a)
	end,function(e,tp)
		local a=Duel.GetFirstTarget()
		if a and a:IsRelateToEffect(e) and a:IsAttackPos() and Duel.ChangePosition(a,POS_FACEUP_DEFENSE)>0 then
			R.temp(e:GetHandler(),a,EFFECT_CANNOT_CHANGE_POSITION,nil,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END+RESET_OPPO_TURN,EFFECT_FLAG_CANNOT_DISABLE)
		end
	end)
	e:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH) c:RegisterEffect(e)
end
s.listed_series={0x7c3}
