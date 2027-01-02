-- Testamentum Jonás, el Vientre del Pez
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	Xyz.AddProcedure(c,aux.FilterBoolFunctionEx(Card.IsSetCard,R.SET),4,2)
	c:EnableReviveLimit()
	local q=R.eff(c,id,0,EFFECT_TYPE_QUICK_O,EVENT_FREE_CHAIN,LOCATION_MZONE,CATEGORY_REMOVE,nil,R.detach(1),function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(Card.IsAbleToRemove,tp,0,LOCATION_GRAVE,1,nil) end
		Duel.SetOperationInfo(0,CATEGORY_REMOVE,nil,1,1-tp,LOCATION_GRAVE)
	end,function(e,tp)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_REMOVE)
		Duel.Remove(Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(Card.IsAbleToRemove),tp,0,LOCATION_GRAVE,1,2,nil),POS_FACEUP,REASON_EFFECT)
	end)
	q:SetCountLimit(1,{id,0})
	q:SetHintTiming(0,TIMING_END_PHASE)
	c:RegisterEffect(q)
	local b=R.eff(c,id,1,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_TO_GRAVE,nil,CATEGORY_TOHAND,function(e) return e:GetHandler():IsPreviousLocation(LOCATION_MZONE) end,nil,R.thtg(R.isT,LOCATION_GRAVE),R.thop(R.isT,LOCATION_GRAVE),EFFECT_FLAG_DELAY)
	b:SetCountLimit(1,{id,1})
	c:RegisterEffect(b)
end
s.listed_series={0x7b2}
