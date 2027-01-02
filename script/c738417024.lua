-- Actualización de Sistema Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local function ex(tc,e,tp,lv,mc) return not tc:IsCode(738417002,738417038) and R.mon(tc) and tc:IsType(TYPE_SYNCHRO) and tc:IsLevel(lv) and tc:IsLevelBelow(10) and tc:IsCanBeSpecialSummoned(e,SUMMON_TYPE_SYNCHRO,tp,false,false) and Duel.GetLocationCountFromEx(tp,tp,mc,tc)>0 end
	local function f(tc,e,tp) return R.syn(tc) and tc:IsLevelAbove(5) and tc:IsLevelBelow(8) and tc:IsAbleToGrave() and Duel.IsExistingMatchingCard(ex,tp,LOCATION_EXTRA,0,1,nil,e,tp,tc:GetLevel()+2,tc) end
	local e=R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_FREE_CHAIN,nil,CATEGORY_SPECIAL_SUMMON,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
        local f=function(tc) return R.mon(tc) and tc:IsDiscardable() end
        if chk==0 then return Duel.IsExistingMatchingCard(f,tp,LOCATION_HAND,0,1,nil) end
        Duel.DiscardHand(tp,f,1,1,REASON_COST+REASON_DISCARD)
    end,function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsControler(tp) and chkc:IsLocation(LOCATION_MZONE) and f(chkc,e,tp) end
		if chk==0 then return Duel.IsExistingTarget(f,tp,LOCATION_MZONE,0,1,nil,e,tp) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TOGRAVE)
		Duel.SelectTarget(tp,f,tp,LOCATION_MZONE,0,1,1,nil,e,tp)
		Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_EXTRA)
	end,function(e,tp)
		local tc=Duel.GetFirstTarget()
		if not (tc and tc:IsRelateToEffect(e) and tc:IsFaceup()) then return end
		local lv=tc:GetLevel()+2
		if Duel.SendtoGrave(tc,REASON_EFFECT)==0 or not tc:IsLocation(LOCATION_GRAVE) then return end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
		local sc=Duel.SelectMatchingCard(tp,ex,tp,LOCATION_EXTRA,0,1,1,nil,e,tp,lv,nil):GetFirst()
		if sc and Duel.SpecialSummon(sc,SUMMON_TYPE_SYNCHRO,tp,tp,false,false,POS_FACEUP)>0 then sc:CompleteProcedure() end
	end,EFFECT_FLAG_CARD_TARGET)
	e:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH) c:RegisterEffect(e)
end
s.listed_series={0x7c3}
