-- Oathfallen Archangel Azazel, the Scapegoat
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	c:EnableReviveLimit()
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,OC.SET),1,99)
	local function s2(c) return OC.st(c) and not c:IsType(TYPE_FIELD) end
	OC.trig(c,id,EVENT_SPSUMMON_SUCCESS,OC.sync,OC.thtg(s2,LOCATION_DECK),OC.thop(s2,LOCATION_DECK),false)
	local tg,op=OC.pick1(function(c,e) return c:IsFaceup() and c:GetAttack()<e:GetHandler():GetAttack() end,0,LOCATION_MZONE,function(e,tp,tc) Duel.Destroy(tc,REASON_EFFECT) end,HINTMSG_DESTROY)
	OC.ign(c,id,function(e,tp,eg,ep,ev,re,r,rp,chk)
		local c=e:GetHandler()
		if chk==0 then return OC.can(tp,3) and c:GetAttackAnnouncedCount()==0 end
		OC.pay(tp,3)
		OC.give(c,c,EFFECT_CANNOT_ATTACK_ANNOUNCE,nil,RESET_PHASE+PHASE_END)
	end,tg,op,EFFECT_FLAG_CARD_TARGET)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
