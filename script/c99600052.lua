-- Oathfallen Lilith, the Mother of Night
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	c:EnableReviveLimit()
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,OC.SET),1,99)
	OC.require(c,function(c) return c:IsSetCard(0x2f6a) and c:IsMonster() and (c:IsFaceup() or c:IsLocation(LOCATION_GRAVE)) end)
	local tg,op=OC.pick1(function(c,e,tp) return OC.mon(c) and c:IsLevelBelow(4) and Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and c:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP_DEFENSE) end,LOCATION_GRAVE,0,function(e,tp,tc)
		if Duel.SpecialSummon(tc,0,tp,tp,false,false,POS_FACEUP_DEFENSE)>0 then OC.negate(e:GetHandler(),tc) end
	end,HINTMSG_SPSUMMON)
	local e=OC.trig(c,id,EVENT_SPSUMMON_SUCCESS,OC.sync,tg,op)
	e:SetProperty(EFFECT_FLAG_CARD_TARGET+EFFECT_FLAG_DELAY)
	OC.ign(c,id,OC.cobro(4),nil,function(e,tp)
		for tc in Duel.GetMatchingGroup(Card.IsFaceup,tp,0,LOCATION_MZONE,nil):Iter() do OC.give(e:GetHandler(),tc,EFFECT_UPDATE_ATTACK,-500,RESET_PHASE+PHASE_END) end
	end)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
