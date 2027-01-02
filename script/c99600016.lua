-- Oathfallen Confessor
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local tg,op=OC.pick1(function(c,e,tp) return OC.mon(c) and c:IsLevelBelow(3) and Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and c:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP_DEFENSE) end,LOCATION_GRAVE,0,function(e,tp,tc)
		Duel.SpecialSummon(tc,0,tp,tp,false,false,POS_FACEUP_DEFENSE)
	end,HINTMSG_SPSUMMON)
	local e=OC.trig(c,id,EVENT_SUMMON_SUCCESS,nil,tg,op)
	e:SetProperty(EFFECT_FLAG_CARD_TARGET+EFFECT_FLAG_DELAY)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
