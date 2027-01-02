-- Testamentum Caín, el Errante
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	local f=function(tc) return R.lv4(tc) and tc:IsAbleToGrave() end
	R.onsum(c,id,0,0,CATEGORY_TOGRAVE,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(f,tp,LOCATION_DECK,0,1,nil) end
		Duel.SetOperationInfo(0,CATEGORY_TOGRAVE,nil,1,tp,LOCATION_DECK)
	end,function(e,tp)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TOGRAVE)
		local g=Duel.SelectMatchingCard(tp,f,tp,LOCATION_DECK,0,1,1,nil)
		if #g>0 then Duel.SendtoGrave(g,REASON_EFFECT) end
		Duel.SetLP(tp,math.max(Duel.GetLP(tp)-500,0))
	end,true)
end
s.listed_series={0x7b2}
