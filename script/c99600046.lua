-- Oathfallen Herald Angel
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	c:EnableReviveLimit()
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,OC.SET),1,99)
	OC.trig(c,id,EVENT_SPSUMMON_SUCCESS,OC.sync,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return OC.canadd(tp) end end,function(e,tp) OC.add(tp,1) end,false)
	OC.ign(c,id,OC.cobro(2),function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsPlayerCanDraw(tp,1) end end,function(e,tp)
		if Duel.Draw(tp,1,REASON_EFFECT)>0 then Duel.ShuffleHand(tp) Duel.DiscardHand(tp,nil,1,1,REASON_EFFECT+REASON_DISCARD) end
	end)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
