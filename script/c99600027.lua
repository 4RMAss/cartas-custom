-- Oathfallen Binding Clause
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local e=OC.act(c,EVENT_CHAINING,function(e,tp,eg,ep,ev,re,r,rp)
		if rp==tp or not Duel.IsChainNegatable(ev) then return false end
		local ex,tg=Duel.GetOperationInfo(ev,CATEGORY_DESTROY)
		return ex and tg and tg:IsExists(function(c) return c:IsControler(tp) and c:IsOnField() and OC.con(c) end,1,nil)
	end,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return true end Duel.SetOperationInfo(0,CATEGORY_NEGATE,eg,1,0,0) end,
	function(e,tp,eg,ep,ev,re) if Duel.NegateActivation(ev) and re:GetHandler():IsRelateToEffect(re) then Duel.Destroy(eg,REASON_EFFECT) end end)
	e:SetCost(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.CheckLPCost(tp,500) end Duel.PayLPCost(tp,500) end)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
