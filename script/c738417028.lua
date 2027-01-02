-- Copia de Seguridad Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local function f(tc,e,tp) return R.isS(tc) and tc:IsType(TYPE_SYNCHRO) and tc:IsPreviousControler(tp) and tc:IsPreviousLocation(LOCATION_MZONE) and tc:IsReason(REASON_BATTLE+REASON_EFFECT) and tc:IsLocation(LOCATION_GRAVE) and tc:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP_DEFENSE) end
	local e=R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_DESTROYED,nil,CATEGORY_SPECIAL_SUMMON,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and eg:IsExists(f,1,nil,e,tp) end
		local g=eg:Filter(f,nil,e,tp)
		Duel.SetTargetCard(g)
	end,function(e,tp)
		if Duel.GetLocationCount(tp,LOCATION_MZONE)<1 then return end
		local g=Duel.GetTargetCards(e)
		if #g==0 then return end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
		local sg=g:Select(tp,1,1,nil)
		if Duel.SpecialSummon(sg,0,tp,tp,false,false,POS_FACEUP_DEFENSE)>0 then R.charge(tp,1,R.isC) end
	end,EFFECT_FLAG_DAMAGE_STEP)
	e:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH) c:RegisterEffect(e)
end
s.listed_series={0x7c3}
