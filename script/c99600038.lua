-- Oathfallen Soul Collector
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local f=aux.AND(OC.mon,Card.IsAbleToDeck)
	OC.act(c,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return OC.canadd(tp) and Duel.IsExistingMatchingCard(f,tp,LOCATION_GRAVE,0,2,nil) end end,
	function(e,tp)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TODECK)
		local g=Duel.SelectMatchingCard(tp,f,tp,LOCATION_GRAVE,0,2,2,nil)
		if #g==2 and Duel.SendtoDeck(g,nil,SEQ_DECKSHUFFLE,REASON_EFFECT)==2 then OC.add(tp,2) end
	end)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
