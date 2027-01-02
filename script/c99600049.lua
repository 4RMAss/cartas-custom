-- Oathfallen Archangel Asmodeus, the Tempting King
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	c:EnableReviveLimit()
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,OC.SET),1,99)
	OC.trig(c,id,EVENT_BATTLE_DESTROYING,aux.bdocon,nil,function(e,tp) OC.add(tp,1) end,true)
	local tg,op=OC.pick1(function(c) return c:IsFaceup() and c:IsControlerCanBeChanged() end,0,LOCATION_MZONE,function(e,tp,tc)
		if Duel.GetControl(tc,tp,PHASE_END,1)~=0 then
			OC.give(e:GetHandler(),tc,EFFECT_CANNOT_ATTACK,nil,RESET_PHASE+PHASE_END)
			OC.give(e:GetHandler(),tc,EFFECT_CANNOT_TRIGGER,1,RESET_PHASE+PHASE_END)
		end
	end,HINTMSG_CONTROL)
	OC.ign(c,id,OC.cobro(3),tg,op,EFFECT_FLAG_CARD_TARGET)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
