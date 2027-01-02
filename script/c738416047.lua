-- Testamentum Daniel en el Foso
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	Xyz.AddProcedure(c,aux.FilterBoolFunctionEx(Card.IsSetCard,R.SET),4,2)
	c:EnableReviveLimit()
	local nf=function(tc) return tc:IsFaceup() and tc:IsType(TYPE_EFFECT) and not tc:IsDisabled() end
	local q=R.eff(c,id,0,EFFECT_TYPE_QUICK_O,EVENT_FREE_CHAIN,LOCATION_MZONE,CATEGORY_DISABLE,nil,R.detach(1),function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and nf(chkc) end
		if chk==0 then return Duel.IsExistingTarget(nf,tp,0,LOCATION_MZONE,1,nil) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_NEGATE)
		Duel.SelectTarget(tp,nf,tp,0,LOCATION_MZONE,1,1,nil)
	end,function(e,tp)
		local c=e:GetHandler()
		local tc=Duel.GetFirstTarget()
		if not (tc:IsRelateToEffect(e) and tc:IsFaceup()) then return end
		Duel.NegateRelatedChain(tc,RESET_TURN_SET)
		R.temp(c,tc,EFFECT_DISABLE)
		R.temp(c,tc,EFFECT_DISABLE_EFFECT,RESET_TURN_SET)
	end,EFFECT_FLAG_CARD_TARGET)
	q:SetCountLimit(1,id)
	q:SetHintTiming(0,TIMINGS_CHECK_MONSTER)
	c:RegisterEffect(q)
end
s.listed_series={0x7b2}
