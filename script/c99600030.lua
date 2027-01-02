-- Oathfallen Dark Return
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local function f(c,e,tp) return OC.mon(c) and Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and c:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP_ATTACK) end
	local tg,op=OC.pick1(f,LOCATION_GRAVE,0,function(e,tp,tc)
		if Duel.SpecialSummon(tc,0,tp,tp,false,false,POS_FACEUP_ATTACK)>0 then OC.negate(e:GetHandler(),tc,RESET_PHASE+PHASE_END) end
	end,HINTMSG_SPSUMMON)
	local e=OC.act(c,nil,nil,tg,op)
	e:SetProperty(EFFECT_FLAG_CARD_TARGET)
	e:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
