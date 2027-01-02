-- Oathfallen Dusk Angel
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	c:EnableReviveLimit()
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,OC.SET),1,99)
	OC.trig(c,id,EVENT_SPSUMMON_SUCCESS,OC.sync,nil,function(e,tp) OC.add(tp,2) end,true)
	OC.ign(c,id,OC.cobro(1),nil,function(e) local c=e:GetHandler() if c:IsRelateToEffect(e) and c:IsFaceup() then OC.give(c,c,EFFECT_UPDATE_ATTACK,500,RESET_PHASE+PHASE_END) end end)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
