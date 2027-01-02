-- Oathfallen Wrath Angel
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	c:EnableReviveLimit()
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,OC.SET),1,99)
	OC.trig(c,id,EVENT_BATTLE_DESTROYING,aux.bdocon,nil,function(e,tp) OC.add(tp,1) end,true)
	OC.ign(c,id,OC.cobro(2),nil,function(e,tp) Duel.Damage(1-tp,600,REASON_EFFECT) end)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
