-- Testamentum Espíritu Santo
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	local mf=function(tc) return R.mon(tc) end
	local a=R.eff(c,id,0,EFFECT_TYPE_ACTIVATE,EVENT_FREE_CHAIN,nil,nil,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(tp) and R.xyz(chkc) end
		if chk==0 then return Duel.IsExistingTarget(R.xyz,tp,LOCATION_MZONE,0,1,nil) and Duel.IsExistingMatchingCard(mf,tp,LOCATION_HAND+LOCATION_GRAVE,0,1,nil) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TARGET)
		Duel.SelectTarget(tp,R.xyz,tp,LOCATION_MZONE,0,1,1,nil)
	end,function(e,tp)
		local tc=Duel.GetFirstTarget()
		if not tc:IsRelateToEffect(e) or tc:IsImmuneToEffect(e) then return end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_XMATERIAL)
		local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(mf),tp,LOCATION_HAND+LOCATION_GRAVE,0,1,1,nil)
		if #g>0 then Duel.Overlay(tc,g) end
	end,EFFECT_FLAG_CARD_TARGET)
	a:SetCountLimit(1,id)
	a:SetHintTiming(0,TIMINGS_CHECK_MONSTER)
	c:RegisterEffect(a)
	local f=function(tc) return R.inlist(tc,R.RUM) end
	local g=R.eff(c,id,1,EFFECT_TYPE_IGNITION,nil,LOCATION_GRAVE,CATEGORY_TOHAND,aux.exccon,aux.bfgcost,R.thtg(f,LOCATION_GRAVE),R.thop(f,LOCATION_GRAVE))
	g:SetCountLimit(1,id)
	c:RegisterEffect(g)
end
s.listed_series={0x7b2}
