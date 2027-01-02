-- Oathfallen Herald of Ruin
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	OC.trig(c,id,EVENT_BE_MATERIAL,function(e,tp,eg,ep,ev,re,r) return r==REASON_SYNCHRO end,nil,function(e)
		local sc=e:GetHandler():GetReasonCard()
		if sc and sc:IsFaceup() then OC.give(e:GetHandler(),sc,EFFECT_UPDATE_ATTACK,300) end
	end,true)
	OC.trig(c,id,EVENT_SUMMON_SUCCESS,nil,OC.thtg(OC.trap,LOCATION_DECK),OC.thop(OC.trap,LOCATION_DECK))
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
