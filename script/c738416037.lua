-- Testamentum Los Diez Mandamientos
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	local pay=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return true end Duel.PayLPCost(tp,math.floor(Duel.GetLP(tp)/2)) end
	local s1=R.eff(c,id,0,EFFECT_TYPE_ACTIVATE,EVENT_SPSUMMON,nil,CATEGORY_DISABLE_SUMMON+CATEGORY_DESTROY,function(e,tp,eg,ep,ev,re,r,rp) return ep==1-tp and Duel.GetCurrentChain(true)==0 and R.has(tp,R.fmon) end,pay,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return true end
		Duel.SetOperationInfo(0,CATEGORY_DISABLE_SUMMON,eg,#eg,0,0)
		Duel.SetOperationInfo(0,CATEGORY_DESTROY,eg,#eg,0,0)
	end,function(e,tp,eg) Duel.NegateSummon(eg) Duel.Destroy(eg,REASON_EFFECT) end)
	s1:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH)
	c:RegisterEffect(s1)
	local s2=R.eff(c,id,0,EFFECT_TYPE_ACTIVATE,EVENT_CHAINING,nil,CATEGORY_NEGATE+CATEGORY_DESTROY,function(e,tp,eg,ep,ev,re,r,rp) return ep==1-tp and (re:IsActiveType(TYPE_MONSTER) or re:IsHasType(EFFECT_TYPE_ACTIVATE)) and Duel.IsChainNegatable(ev) and R.has(tp,R.fmon) end,pay,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return true end
		Duel.SetOperationInfo(0,CATEGORY_NEGATE,eg,1,0,0)
		if re:GetHandler():IsDestructable() and re:GetHandler():IsRelateToEffect(re) then Duel.SetOperationInfo(0,CATEGORY_DESTROY,eg,1,0,0) end
	end,function(e,tp,eg,ep,ev,re)
		if Duel.NegateActivation(ev) and re:GetHandler():IsRelateToEffect(re) then Duel.Destroy(eg,REASON_EFFECT) end
	end)
	s2:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH)
	c:RegisterEffect(s2)
end
s.listed_series={0x7b2}
