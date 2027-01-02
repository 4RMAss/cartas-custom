-- Testamentum Adán y Eva, los Exiliados
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	Xyz.AddProcedure(c,aux.FilterBoolFunctionEx(Card.IsSetCard,R.SET),4,2)
	c:EnableReviveLimit()
	local a=R.eff(c,id,0,EFFECT_TYPE_IGNITION,nil,LOCATION_MZONE,CATEGORY_DRAW+CATEGORY_HANDES,nil,R.detach(1),function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsPlayerCanDraw(tp,1) end
		Duel.SetOperationInfo(0,CATEGORY_DRAW,nil,0,tp,1)
	end,function(e,tp)
		if Duel.Draw(tp,1,REASON_EFFECT)>0 then Duel.ShuffleHand(tp) Duel.BreakEffect() Duel.DiscardHand(tp,nil,1,1,REASON_EFFECT+REASON_DISCARD) end
	end)
	a:SetCountLimit(1,{id,0})
	c:RegisterEffect(a)
	local f=function(tc,e,tp) return (tc:IsCode(R.id(7)) or tc:IsCode(R.id(8))) and tc:IsCanBeSpecialSummoned(e,0,tp,false,false) end
	local b=R.eff(c,id,1,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_TO_GRAVE,nil,CATEGORY_SPECIAL_SUMMON,function(e) return e:GetHandler():IsPreviousLocation(LOCATION_MZONE) end,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and Duel.IsExistingMatchingCard(f,tp,LOCATION_GRAVE,0,1,nil,e,tp) end
		Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_GRAVE)
	end,function(e,tp)
		local ft=math.min(Duel.GetLocationCount(tp,LOCATION_MZONE),2)
		if ft<1 then return end
		if Duel.IsPlayerAffectedByEffect(tp,CARD_BLUEEYES_SPIRIT) then ft=1 end
		local g=Duel.GetMatchingGroup(aux.NecroValleyFilter(f),tp,LOCATION_GRAVE,0,nil,e,tp)
		if #g==0 then return end
		local sg=aux.SelectUnselectGroup(g,e,tp,1,ft,aux.dncheck,1,tp,HINTMSG_SPSUMMON)
		Duel.SpecialSummon(sg,0,tp,tp,false,false,POS_FACEUP)
	end,EFFECT_FLAG_DELAY)
	b:SetCountLimit(1,{id,1})
	c:RegisterEffect(b)
end
s.listed_series={0x7b2}
