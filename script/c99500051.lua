-- Seraph Choir Archangel Amenadiel, the Firstborn of Heaven
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.synchro(c)
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,SC.SET),1,99)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetType(EFFECT_TYPE_QUICK_O)
	e:SetCode(EVENT_FREE_CHAIN)
	e:SetRange(LOCATION_MZONE)
	e:SetProperty(EFFECT_FLAG_CARD_TARGET)
	e:SetHintTiming(0,TIMINGS_CHECK_MONSTER+TIMING_BATTLE_START)
	e:SetCountLimit(1)
	e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and chkc:IsFaceup() end
		if chk==0 then return Duel.IsExistingTarget(Card.IsFaceup,tp,0,LOCATION_MZONE,1,nil) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
		Duel.SelectTarget(tp,Card.IsFaceup,tp,0,LOCATION_MZONE,1,1,nil)
	end)
	e:SetOperation(function(e)
		local tc=Duel.GetFirstTarget()
		if tc:IsRelateToEffect(e) and tc:IsFaceup() then
			SC.give(e:GetHandler(),tc,EFFECT_CANNOT_ATTACK,nil,RESET_PHASE+PHASE_END)
			SC.give(e:GetHandler(),tc,EFFECT_CANNOT_TRIGGER,1,RESET_PHASE+PHASE_END)
		end
	end)
	c:RegisterEffect(e)
	SC.castigo(c,id,function(e,tp)
		local o=1-tp
		Duel.SkipPhase(Duel.GetTurnPlayer(),PHASE_BATTLE,RESET_PHASE+PHASE_BATTLE_STEP,1)
		local turn=Duel.GetTurnCount()
		SC.player(e:GetHandler(),o,EFFECT_CANNOT_BP,nil,nil,RESET_PHASE+PHASE_END,SC.turns(o,1),
			function() return Duel.GetTurnPlayer()==o and Duel.GetTurnCount()>turn end)
	end)
	SC.flush()
end
s.listed_series={SC.SET}
