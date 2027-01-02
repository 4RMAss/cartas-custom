-- Testamentum José, Gobernador de Egipto
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	Xyz.AddProcedure(c,aux.FilterBoolFunctionEx(Card.IsSetCard,R.SET),6,2)
	c:EnableReviveLimit()
	local q=R.eff(c,id,0,EFFECT_TYPE_QUICK_O,EVENT_FREE_CHAIN,LOCATION_MZONE,nil,nil,R.detach(1),function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(Card.IsFaceup,tp,0,LOCATION_MZONE,1,nil) end
	end,function(e,tp)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
		local tc=Duel.SelectMatchingCard(tp,Card.IsFaceup,tp,0,LOCATION_MZONE,1,1,nil):GetFirst()
		if tc then R.temp(e:GetHandler(),tc,EFFECT_CANNOT_ATTACK) end
	end)
	q:SetCountLimit(1,{id,0})
	q:SetHintTiming(TIMING_DRAW_PHASE,TIMING_STANDBY_PHASE+TIMING_MAIN_END)
	c:RegisterEffect(q)
	local hf=function(tc,p) return tc:IsControler(p) and tc:IsPreviousLocation(LOCATION_DECK) end
	local d=R.eff(c,id,1,EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_O,EVENT_TO_HAND,LOCATION_MZONE,CATEGORY_DRAW,function(e,tp,eg) return Duel.GetCurrentPhase()~=PHASE_DRAW and eg:IsExists(hf,1,nil,1-tp) end,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsPlayerCanDraw(tp,1) end
		Duel.SetOperationInfo(0,CATEGORY_DRAW,nil,0,tp,1)
	end,function(e,tp) Duel.Draw(tp,1,REASON_EFFECT) end,EFFECT_FLAG_DELAY)
	d:SetCountLimit(1,{id,1})
	c:RegisterEffect(d)
end
s.listed_series={0x7b2}
