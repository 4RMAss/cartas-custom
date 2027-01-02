-- Oathfallen Archangel Abaddon, the Destroyer
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	c:EnableReviveLimit()
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,OC.SET),1,99)
	OC.trig(c,id,EVENT_BATTLE_DESTROYING,aux.bdocon,nil,function(e,tp) Duel.Damage(1-tp,500,REASON_EFFECT) end,true)
	local tg,op=OC.pick1(aux.TRUE,0,LOCATION_ONFIELD,function(e,tp,tc) Duel.Destroy(tc,REASON_EFFECT) end,HINTMSG_DESTROY)
	OC.ign(c,id,function(e,tp,eg,ep,ev,re,r,rp,chk)
		local c=e:GetHandler()
		if chk==0 then return OC.can(tp,4) and c:GetAttackAnnouncedCount()==0 end
		OC.pay(tp,4)
		OC.give(c,c,EFFECT_CANNOT_ATTACK_ANNOUNCE,nil,RESET_PHASE+PHASE_END)
	end,tg,op,EFFECT_FLAG_CARD_TARGET)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
