-- Seraph Choir Judgment
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local e=SC.act(c,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsOnField() and chkc:IsControler(1-tp) and chkc:IsSpellTrap() end
		if chk==0 then return Duel.IsExistingTarget(Card.IsSpellTrap,tp,0,LOCATION_ONFIELD,1,nil) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
		local g=Duel.SelectTarget(tp,Card.IsSpellTrap,tp,0,LOCATION_ONFIELD,1,1,nil)
		Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,1,0,0)
	end,function(e)
		local tc=Duel.GetFirstTarget()
		if tc:IsRelateToEffect(e) then Duel.Destroy(tc,REASON_EFFECT) end
	end)
	e:SetProperty(EFFECT_FLAG_CARD_TARGET)
	e:SetHintTiming(0,TIMINGS_CHECK_MONSTER+TIMING_END_PHASE)
	SC.flush()
end
s.listed_series={SC.SET}
