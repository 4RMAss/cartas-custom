-- Oathfallen Mephistopheles, the Notary of Hell
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	c:EnableReviveLimit()
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,OC.SET),1,99)
	OC.trig(c,id,EVENT_SPSUMMON_SUCCESS,OC.sync,nil,function(e,tp) for tc in OC.cons(tp):Iter() do tc:AddCounter(OC.CT,1) end end,true)
	OC.field(c,LOCATION_MZONE,EFFECT_UPDATE_ATTACK,LOCATION_MZONE,0,function(e,c) return c:IsSetCard(OC.SET) end,200)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
