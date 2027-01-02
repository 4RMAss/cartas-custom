-- Seraph Choir Chalice
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local f=aux.AND(SC.mon,Card.IsAbleToDeck)
	SC.act(c,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsPlayerCanDraw(tp,1) and Duel.IsExistingMatchingCard(f,tp,LOCATION_GRAVE,0,2,nil) end
	end,function(e,tp)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TODECK)
		local g=Duel.SelectMatchingCard(tp,f,tp,LOCATION_GRAVE,0,2,2,nil)
		if #g==2 and Duel.SendtoDeck(g,nil,SEQ_DECKSHUFFLE,REASON_EFFECT)==2 then
			Duel.BreakEffect()
			Duel.Draw(tp,1,REASON_EFFECT)
		end
	end)
	SC.flush()
end
s.listed_series={SC.SET}
