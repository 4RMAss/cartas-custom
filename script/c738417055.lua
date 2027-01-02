-- Sobrecarga Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local e=R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_ATTACK_ANNOUNCE,nil,CATEGORY_ATKCHANGE,function(e,tp) return Duel.GetAttacker():IsControler(1-tp) and Duel.GetCounter(tp,1,0,R.CT)>0 end,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.GetAttacker():IsFaceup() end
		Duel.SetTargetCard(Duel.GetAttacker())
	end,function(e,tp)
		local a=Duel.GetFirstTarget()
		if a and a:IsRelateToEffect(e) and a:IsFaceup() then R.temp(e:GetHandler(),a,EFFECT_UPDATE_ATTACK,-200*Duel.GetCounter(tp,1,0,R.CT)) end
	end)
	e:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH) c:RegisterEffect(e)
end
s.listed_series={0x7c3}
