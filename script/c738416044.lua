-- Testamentum Moisés, Libertador
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	Xyz.AddProcedure(c,aux.FilterBoolFunctionEx(Card.IsSetCard,R.SET),6,2)
	c:EnableReviveLimit()
	local a=R.eff(c,id,0,EFFECT_TYPE_IGNITION,nil,LOCATION_MZONE,CATEGORY_TOHAND,nil,R.detach(1),function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(Card.IsAbleToHand,tp,0,LOCATION_ONFIELD,1,nil) end
		Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,1-tp,LOCATION_ONFIELD)
	end,function(e,tp)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_RTOHAND)
		Duel.SendtoHand(Duel.SelectMatchingCard(tp,Card.IsAbleToHand,tp,0,LOCATION_ONFIELD,1,1,nil),nil,REASON_EFFECT)
	end)
	a:SetCountLimit(1)
	c:RegisterEffect(a)
	local t=R.eff(c,id,nil,EFFECT_TYPE_FIELD,EFFECT_CANNOT_BE_EFFECT_TARGET,LOCATION_MZONE,nil,function(e) return R.matnamed(e:GetHandler(),R.MOISES) end)
	t:SetTargetRange(LOCATION_MZONE,0)
	t:SetTarget(function(e,tc) return R.isT(tc) end)
	t:SetValue(aux.tgoval)
	c:RegisterEffect(t)
end
s.listed_series={0x7b2}
