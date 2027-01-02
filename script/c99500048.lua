-- Seraph Choir Archangel Raphael, the Healer of God
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.synchro(c)
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,SC.SET),1,99)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetType(EFFECT_TYPE_IGNITION)
	e:SetRange(LOCATION_MZONE)
	e:SetProperty(EFFECT_FLAG_CARD_TARGET)
	e:SetCountLimit(1)
	e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsLocation(LOCATION_GRAVE) and chkc:IsControler(tp) and SC.mon(chkc) end
		if chk==0 then return Duel.IsExistingTarget(SC.mon,tp,LOCATION_GRAVE,0,1,nil) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TARGET)
		Duel.SelectTarget(tp,SC.mon,tp,LOCATION_GRAVE,0,1,1,nil)
	end)
	e:SetOperation(function(e,tp)
		local tc=Duel.GetFirstTarget()
		if tc:IsRelateToEffect(e) then Duel.Recover(tp,math.min(800,math.max(tc:GetAttack(),0)),REASON_EFFECT) end
	end)
	c:RegisterEffect(e)
	SC.castigo(c,id,function(e,tp,rc,p,on) if on then Duel.SendtoDeck(rc,nil,SEQ_DECKSHUFFLE,REASON_EFFECT) end end)
	SC.flush()
end
s.listed_series={SC.SET}
