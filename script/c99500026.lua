-- Seraph Choir Hymn
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.act(c)
	local f=function(c) return SC.mon(c) and c:IsLevelBelow(3) and c:IsAbleToHand() end
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_O)
	e:SetCode(EVENT_PHASE+PHASE_STANDBY)
	e:SetProperty(EFFECT_FLAG_CARD_TARGET)
	e:SetRange(LOCATION_SZONE)
	e:SetCountLimit(1)
	e:SetCondition(function(e,tp) return Duel.GetTurnPlayer()==tp end)
	e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsLocation(LOCATION_GRAVE) and chkc:IsControler(tp) and f(chkc) end
		if chk==0 then return Duel.IsExistingTarget(f,tp,LOCATION_GRAVE,0,1,nil) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND)
		Duel.SelectTarget(tp,f,tp,LOCATION_GRAVE,0,1,1,nil)
	end)
	e:SetOperation(function(e,tp)
		local tc=Duel.GetFirstTarget()
		if e:GetHandler():IsRelateToEffect(e) and tc:IsRelateToEffect(e) then Duel.SendtoHand(tc,nil,REASON_EFFECT) end
	end)
	c:RegisterEffect(e)
	SC.field(c,LOCATION_SZONE,EFFECT_UPDATE_DEFENSE,LOCATION_MZONE,0,function(e,c) return c:IsSetCard(SC.SET) and c:IsDefensePos() end,300)
	SC.flush()
end
s.listed_series={SC.SET}
