-- Seraph Choir Cherub
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local h=Effect.CreateEffect(c)
	h:SetDescription(aux.Stringid(id,0))
	h:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_O)
	h:SetProperty(EFFECT_FLAG_DELAY)
	h:SetCode(EVENT_SUMMON_SUCCESS)
	h:SetRange(LOCATION_HAND)
	h:SetCountLimit(1,id)
	h:SetCondition(function(e,tp,eg) return eg:IsExists(function(c) return SC.fmon(c) and c:IsControler(tp) end,1,nil) end)
	h:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and e:GetHandler():IsCanBeSpecialSummoned(e,0,tp,false,false) end
		Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,e:GetHandler(),1,0,0)
	end)
	h:SetOperation(function(e,tp)
		local c=e:GetHandler()
		if c:IsRelateToEffect(e) then Duel.SpecialSummon(c,0,tp,tp,false,false,POS_FACEUP) end
	end)
	c:RegisterEffect(h)
	local e=SC.trig(c,id,EVENT_SUMMON_SUCCESS,nil,function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and chkc:IsFaceup() end
		if chk==0 then return Duel.IsExistingTarget(Card.IsFaceup,tp,0,LOCATION_MZONE,1,nil) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
		Duel.SelectTarget(tp,Card.IsFaceup,tp,0,LOCATION_MZONE,1,1,nil)
	end,function(e,tp)
		local tc=Duel.GetFirstTarget()
		if tc:IsRelateToEffect(e) and tc:IsFaceup() then SC.give(e:GetHandler(),tc,EFFECT_UPDATE_ATTACK,-500,RESET_PHASE+PHASE_END) end
	end)
	e:SetProperty(EFFECT_FLAG_CARD_TARGET+EFFECT_FLAG_DELAY)
	SC.flush()
end
s.listed_series={SC.SET}
