-- Testamentum Salomón, el Rey Sabio
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	R.handproc(c,id,0,function(tp) return Duel.IsExistingMatchingCard(R.fmon,tp,LOCATION_MZONE,0,2,nil) end)
	local a=R.eff(c,id,0,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_SPSUMMON_SUCCESS,nil,CATEGORY_TOHAND,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(Card.IsFacedown,tp,0,LOCATION_ONFIELD,1,nil) end
	end,function(e,tp)
		local g=Duel.GetMatchingGroup(Card.IsFacedown,tp,0,LOCATION_ONFIELD,nil)
		if #g==0 then return end
		Duel.ConfirmCards(tp,g)
		if g:IsExists(Card.IsAbleToHand,1,nil) and Duel.SelectYesNo(tp,aux.Stringid(id,1)) then
			Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_RTOHAND)
			Duel.SendtoHand(g:FilterSelect(tp,Card.IsAbleToHand,1,1,nil),nil,REASON_EFFECT)
		end
	end,EFFECT_FLAG_DELAY)
	a:SetCountLimit(1,{id,1})
	c:RegisterEffect(a)
end
s.listed_series={0x7b2}
