-- Testamentum Subida de Rango: La Alianza
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	local f=function(tc,e,tp) return R.xyz(tc) and tc:IsRank(4) and R.canrum(tc,e,tp,6) end
	local a=R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_FREE_CHAIN,nil,CATEGORY_SPECIAL_SUMMON,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(tp) and f(chkc,e,tp) end
		if chk==0 then return Duel.IsExistingTarget(f,tp,LOCATION_MZONE,0,1,nil,e,tp) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TARGET)
		Duel.SelectTarget(tp,f,tp,LOCATION_MZONE,0,1,1,nil,e,tp)
		Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_EXTRA)
	end,function(e,tp)
		local tc=Duel.GetFirstTarget()
		if not (tc:IsRelateToEffect(e) and tc:IsFaceup() and tc:IsControler(tp)) or tc:IsImmuneToEffect(e) then return end
		local sc=R.rankup(e,tp,tc,6)
		if not sc then return end
		local mf=function(mc) return R.mon(mc) end
		if Duel.IsExistingMatchingCard(aux.NecroValleyFilter(mf),tp,LOCATION_GRAVE,0,1,nil) and Duel.SelectYesNo(tp,aux.Stringid(R.id(3),0)) then
			Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_XMATERIAL)
			Duel.Overlay(sc,Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(mf),tp,LOCATION_GRAVE,0,1,1,nil))
		end
	end,EFFECT_FLAG_CARD_TARGET)
	a:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH)
	a:SetHintTiming(0,TIMINGS_CHECK_MONSTER)
	c:RegisterEffect(a)
end
s.listed_series={0x7b2}
