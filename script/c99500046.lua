-- Seraph Choir Vigil Angel
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.synchro(c)
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,SC.SET),1,99)
	local f=aux.AND(SC.mon,Card.IsAbleToDeck)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetType(EFFECT_TYPE_IGNITION)
	e:SetRange(LOCATION_MZONE)
	e:SetProperty(EFFECT_FLAG_CARD_TARGET)
	e:SetCountLimit(1)
	e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsLocation(LOCATION_GRAVE) and chkc:IsControler(tp) and f(chkc) end
		if chk==0 then return Duel.IsExistingTarget(f,tp,LOCATION_GRAVE,0,1,nil) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TODECK)
		Duel.SelectTarget(tp,f,tp,LOCATION_GRAVE,0,1,1,nil)
	end)
	e:SetOperation(function(e,tp)
		local tc=Duel.GetFirstTarget()
		if tc:IsRelateToEffect(e) and Duel.SendtoDeck(tc,nil,SEQ_DECKSHUFFLE,REASON_EFFECT)>0 then Duel.Recover(tp,500,REASON_EFFECT) end
	end)
	c:RegisterEffect(e)
	SC.castigo(c,id,function(e,tp,rc,p)
		local turn=Duel.GetTurnCount()
		SC.player(e:GetHandler(),p,EFFECT_CANNOT_ACTIVATE,nil,
			function(e,re,tp) return re:IsHasType(EFFECT_TYPE_ACTIVATE) and re:IsActiveType(TYPE_SPELL) end,
			RESET_PHASE+PHASE_END,SC.turns(p,1),
			function(e) return Duel.GetTurnPlayer()==p and Duel.GetTurnCount()>turn end)
	end)
	SC.flush()
end
s.listed_series={SC.SET}
