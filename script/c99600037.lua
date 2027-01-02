-- Oathfallen Final Clause
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local e=OC.act(c,EVENT_CHAINING,function(e,tp,eg,ep,ev,re,r,rp)
		if rp==tp or not Duel.IsChainNegatable(ev) then return false end
		return OC.has(tp,OC.synset,LOCATION_MZONE,nil)
	end,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return true end Duel.SetOperationInfo(0,CATEGORY_NEGATE,eg,1,0,0) end,
	function(e,tp,eg,ep,ev,re) if Duel.NegateActivation(ev) and re:GetHandler():IsRelateToEffect(re) then Duel.Destroy(eg,REASON_EFFECT) end end)
	e:SetCost(OC.cobro(3))
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
