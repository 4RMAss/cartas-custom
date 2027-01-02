-- Pixel Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	R.onsum(c,id,0,1,CATEGORY_TOHAND,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.GetFieldGroupCount(tp,LOCATION_DECK,0)>=3 end end,function(e,tp)
		if Duel.GetFieldGroupCount(tp,LOCATION_DECK,0)<3 then return end
		Duel.ConfirmDecktop(tp,3)
		local sg=Duel.GetDecktopGroup(tp,3):Filter(function(tc) return R.isS(tc) and tc:IsAbleToHand() end,nil)
		local n=3
		if #sg>0 then
			Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND)
			local t=sg:Select(tp,1,1,nil)
			Duel.DisableShuffleCheck()
			Duel.SendtoHand(t,nil,REASON_EFFECT)
			Duel.ConfirmCards(1-tp,t)
			Duel.ShuffleHand(tp)
			n=2
		end
		Duel.MoveToDeckBottom(n,tp)
		Duel.SortDeckbottom(tp,tp,n)
	end,"ns")
end
s.listed_series={0x7c3}
