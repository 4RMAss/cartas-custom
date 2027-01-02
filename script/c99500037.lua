-- Seraph Choir Verdict
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local e=SC.act(c,EVENT_CHAINING,function(e,tp,eg,ep,ev,re,r,rp)
		return rp==1-tp and Duel.IsChainNegatable(ev) and SC.has(tp,function(c) return SC.fmon(c) and c:IsType(TYPE_SYNCHRO) end,LOCATION_MZONE,nil)
	end,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return true end
		Duel.SetOperationInfo(0,CATEGORY_NEGATE,eg,1,0,0)
	end,function(e,tp,eg,ep,ev,re,r,rp)
		if Duel.NegateActivation(ev) and re:GetHandler():IsRelateToEffect(re) then Duel.Destroy(eg,REASON_EFFECT) end
	end)
	e:SetCost(function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.CheckLPCost(tp,1000) end
		Duel.PayLPCost(tp,1000)
	end)
	SC.flush()
end
s.listed_series={SC.SET}
