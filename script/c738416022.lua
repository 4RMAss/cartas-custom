-- Testamentum Ester, la Reina Valiente
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	local pf=function(tc) return tc:IsCanChangePosition() end
	R.onsum(c,id,0,0,CATEGORY_POSITION,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(pf,tp,0,LOCATION_MZONE,1,nil) end
	end,function(e,tp)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_POSCHANGE)
		local g=Duel.SelectMatchingCard(tp,pf,tp,0,LOCATION_MZONE,1,1,nil)
		if #g>0 then Duel.ChangePosition(g,POS_FACEUP_DEFENSE,POS_FACEDOWN_DEFENSE,POS_FACEUP_ATTACK,POS_FACEUP_ATTACK) end
	end,true)
	local q=R.eff(c,id,1,EFFECT_TYPE_QUICK_O,EVENT_FREE_CHAIN,LOCATION_MZONE,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return e:GetHandler():IsAbleToGraveAsCost() end
		Duel.SendtoGrave(e:GetHandler(),REASON_COST)
	end,nil,function(e,tp)
		local p=R.eff(e:GetHandler(),id,nil,EFFECT_TYPE_FIELD,EFFECT_INDESTRUCTABLE_EFFECT)
		p:SetTargetRange(LOCATION_MZONE,0)
		p:SetTarget(function(e,tc) return R.isT(tc) end)
		p:SetValue(1)
		p:SetReset(RESET_PHASE+PHASE_END)
		Duel.RegisterEffect(p,tp)
	end)
	q:SetCountLimit(1,{id,1})
	q:SetHintTiming(0,TIMINGS_CHECK_MONSTER)
	c:RegisterEffect(q)
end
s.listed_series={0x7b2}
