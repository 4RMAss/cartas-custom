-- Testamentum Subida de Rango: La Resurrección
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	local function ex(c,rk) return c:IsSetCard(R.SET) and c:IsType(TYPE_XYZ) and c:IsRank(rk) end
	local f=function(tc,e,tp) return tc:IsSetCard(R.SET) and tc:IsType(TYPE_XYZ) and (tc:IsRank(4) or tc:IsRank(6)) and tc:IsCanBeSpecialSummoned(e,0,tp,false,false)
		and Duel.IsExistingMatchingCard(ex,tp,LOCATION_EXTRA,0,1,nil,tc:GetRank()+2) end
	local a=R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_FREE_CHAIN,nil,CATEGORY_SPECIAL_SUMMON,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsLocation(LOCATION_GRAVE) and chkc:IsControler(tp) and f(chkc,e,tp) end
		if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and Duel.IsExistingTarget(f,tp,LOCATION_GRAVE,0,1,nil,e,tp) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
		local g=Duel.SelectTarget(tp,f,tp,LOCATION_GRAVE,0,1,1,nil,e,tp)
		Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,g,1,0,0)
	end,function(e,tp)
		local tc=Duel.GetFirstTarget()
		if not tc:IsRelateToEffect(e) or Duel.SpecialSummon(tc,0,tp,tp,false,false,POS_FACEUP)==0 then return end
		Duel.BreakEffect()
		R.rankup(e,tp,tc,tc:GetRank()+2)
	end,EFFECT_FLAG_CARD_TARGET)
	a:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH)
	c:RegisterEffect(a)
end
s.listed_series={0x7b2}
