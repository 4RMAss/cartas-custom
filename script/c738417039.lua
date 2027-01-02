-- Afinador Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local function f(tc,e,tp) return R.mon(tc) and tc:IsLevelBelow(4) and tc:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP_DEFENSE) end
	local e=R.eff(c,id,0,EFFECT_TYPE_IGNITION,nil,LOCATION_MZONE,CATEGORY_SPECIAL_SUMMON,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsControler(tp) and chkc:IsLocation(LOCATION_GRAVE) and f(chkc,e,tp) end
		if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and Duel.IsExistingTarget(f,tp,LOCATION_GRAVE,0,1,nil,e,tp) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
		local g=Duel.SelectTarget(tp,f,tp,LOCATION_GRAVE,0,1,1,nil,e,tp)
		Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,g,1,0,0)
	end,function(e,tp)
		local tc=Duel.GetFirstTarget()
		if not (tc and tc:IsRelateToEffect(e) and Duel.GetLocationCount(tp,LOCATION_MZONE)>0) then return end
		if not Duel.SpecialSummonStep(tc,0,tp,tp,false,false,POS_FACEUP_DEFENSE) then return end
		R.temp(e:GetHandler(),tc,EFFECT_DISABLE,nil,RESET_EVENT+RESETS_STANDARD)
		R.temp(e:GetHandler(),tc,EFFECT_DISABLE_EFFECT,nil,RESET_EVENT+RESETS_STANDARD)
		Duel.SpecialSummonComplete()
		local l=Effect.CreateEffect(e:GetHandler())
		l:SetType(EFFECT_TYPE_FIELD)
		l:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
		l:SetCode(EFFECT_CANNOT_SPECIAL_SUMMON)
		l:SetTargetRange(1,0)
		l:SetTarget(function(e,sc) return not sc:IsSetCard(R.SET) end)
		l:SetReset(RESET_PHASE+PHASE_END)
		Duel.RegisterEffect(l,tp)
	end,EFFECT_FLAG_CARD_TARGET)
	R.reg(c,e,1)
end
s.listed_series={0x7c3}
