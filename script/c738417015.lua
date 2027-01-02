-- Cortafuegos Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local e=R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_ATTACK_ANNOUNCE,nil,nil,function(e,tp) return Duel.GetAttacker():IsControler(1-tp) and R.has(tp,R.fmon) end,nil,nil,function(e,tp)
		local a=Duel.GetAttacker()
		if not Duel.NegateAttack() then return end
		R.charge(tp,1,R.isC)
		if R.has(tp,R.syn) and a:IsRelateToBattle() and a:IsAttackPos() and a:IsCanChangePosition() and Duel.SelectYesNo(tp,aux.Stringid(id,1)) then Duel.ChangePosition(a,POS_FACEUP_DEFENSE) end
	end)
	e:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH) c:RegisterEffect(e)
end
s.listed_series={0x7c3}
