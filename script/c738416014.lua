-- Testamentum La Torre de Babel
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	local pf=function(tc) return tc:IsAttackPos() and tc:IsCanChangePosition() end
	local a=R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_ATTACK_ANNOUNCE,nil,CATEGORY_POSITION,function(e,tp) return Duel.GetAttacker():IsControler(1-tp) end,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(pf,tp,0,LOCATION_MZONE,1,nil) end
	end,function(e,tp)
		local g=Duel.GetMatchingGroup(pf,tp,0,LOCATION_MZONE,nil)
		if #g==0 then return end
		Duel.ChangePosition(g,POS_FACEUP_DEFENSE)
		local dg=g:Filter(function(tc) return tc:IsDefensePos() and tc:IsDefenseBelow(2000) end,nil)
		if R.has(tp,R.xyz) and #dg>0 and Duel.SelectYesNo(tp,aux.Stringid(id,0)) then
			Duel.BreakEffect()
			Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
			Duel.Destroy(dg:Select(tp,1,1,nil),REASON_EFFECT)
		end
	end)
	a:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH)
	c:RegisterEffect(a)
end
s.listed_series={0x7b2}
