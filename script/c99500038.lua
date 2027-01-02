-- Seraph Choir Offering
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.act(c,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsPlayerCanDraw(tp,2) end end,
	function(e,tp)
		if Duel.Draw(tp,2,REASON_EFFECT)==0 then return end
		local g=Duel.GetOperatedGroup()
		Duel.ShuffleHand(tp)
		Duel.BreakEffect()
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DISCARD)
		Duel.SendtoGrave(g:Select(tp,1,1,nil),REASON_EFFECT+REASON_DISCARD)
	end)
	SC.flush()
end
s.listed_series={SC.SET}
