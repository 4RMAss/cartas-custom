-- Oathfallen Dragon Angel
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	c:EnableReviveLimit()
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,OC.SET),1,99)
	local p=Effect.CreateEffect(c)
	p:SetType(EFFECT_TYPE_SINGLE)
	p:SetCode(EFFECT_PIERCE)
	c:RegisterEffect(p)
	local tg,op=OC.pick1(Card.IsSpellTrap,0,LOCATION_ONFIELD,function(e,tp,tc) Duel.Destroy(tc,REASON_EFFECT) end,HINTMSG_DESTROY)
	OC.ign(c,id,OC.cobro(3),tg,op,EFFECT_FLAG_CARD_TARGET)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
