-- Seraph Choir Wings
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local function f(c,tp) return c:IsControler(tp) and c:IsLocation(LOCATION_MZONE) and SC.fmon(c) end
	local e=SC.act(c,EVENT_CHAINING,function(e,tp,eg,ep,ev,re,r,rp)
		if rp==tp or not Duel.IsChainNegatable(ev) then return false end
		for _,cat in ipairs({CATEGORY_DESTROY,CATEGORY_REMOVE,CATEGORY_TOHAND,CATEGORY_TODECK}) do
			local ex,tg=Duel.GetOperationInfo(ev,cat)
			if ex and tg and tg:IsExists(f,1,nil,tp) then return true end
		end
		return false
	end,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return true end
		Duel.SetOperationInfo(0,CATEGORY_NEGATE,eg,1,0,0)
	end,function(e,tp,eg,ep,ev,re,r,rp)
		if Duel.NegateActivation(ev) and re:GetHandler():IsRelateToEffect(re) then Duel.Destroy(eg,REASON_EFFECT) end
	end)
	e:SetCost(function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(Card.IsDiscardable,tp,LOCATION_HAND,0,1,e:GetHandler()) end
		Duel.DiscardHand(tp,Card.IsDiscardable,1,1,REASON_COST+REASON_DISCARD)
	end)
	SC.flush()
end
s.listed_series={SC.SET}
