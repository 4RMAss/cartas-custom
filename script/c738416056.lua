-- Testamentum El Maná del Cielo
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	c:SetUniqueOnField(1,0,id)
	c:RegisterEffect(R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_FREE_CHAIN))
	local mf=function(tc) return R.mon(tc) end
	local a=R.eff(c,id,0,EFFECT_TYPE_IGNITION,nil,LOCATION_SZONE,nil,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(tp) and R.xyz(chkc) end
		if chk==0 then return Duel.IsExistingTarget(R.xyz,tp,LOCATION_MZONE,0,1,nil) and Duel.IsExistingMatchingCard(mf,tp,LOCATION_GRAVE,0,1,nil) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TARGET)
		Duel.SelectTarget(tp,R.xyz,tp,LOCATION_MZONE,0,1,1,nil)
	end,function(e,tp)
		local tc=Duel.GetFirstTarget()
		if not e:GetHandler():IsRelateToEffect(e) or not tc:IsRelateToEffect(e) or tc:IsImmuneToEffect(e) then return end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_XMATERIAL)
		local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(mf),tp,LOCATION_GRAVE,0,1,1,nil)
		if #g>0 then Duel.Overlay(tc,g) end
	end,EFFECT_FLAG_CARD_TARGET)
	a:SetCountLimit(1)
	c:RegisterEffect(a)
end
s.listed_series={0x7b2}
