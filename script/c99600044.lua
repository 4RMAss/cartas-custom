-- Oathfallen Scholar Angel
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	c:EnableReviveLimit()
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,OC.SET),1,99)
	local f=function(c) return c:IsSetCard(OC.CON) end
	OC.trig(c,id,EVENT_SPSUMMON_SUCCESS,OC.sync,OC.thtg(f,LOCATION_GRAVE),OC.thop(f,LOCATION_GRAVE),false)
	OC.ign(c,id,OC.cobro(2),OC.thtg(OC.trap,LOCATION_GRAVE),OC.thop(OC.trap,LOCATION_GRAVE))
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
