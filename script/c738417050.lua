-- Reinicio Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local f=function(tc) return R.mon(tc) and tc:IsAbleToDeck() end
	local e=R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_FREE_CHAIN,nil,CATEGORY_TODECK+CATEGORY_DRAW,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsPlayerCanDraw(tp,1) and Duel.IsExistingMatchingCard(f,tp,LOCATION_GRAVE,0,3,nil) end
		Duel.SetOperationInfo(0,CATEGORY_TODECK,nil,3,tp,LOCATION_GRAVE)
	end,function(e,tp)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TODECK)
		local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(f),tp,LOCATION_GRAVE,0,3,3,nil)
		if #g==3 and Duel.SendtoDeck(g,nil,SEQ_DECKSHUFFLE,REASON_EFFECT)>0 then Duel.BreakEffect() Duel.Draw(tp,1,REASON_EFFECT) end
	end)
	e:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH) c:RegisterEffect(e)
end
s.listed_series={0x7c3}
