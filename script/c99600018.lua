-- Oathfallen Lancer
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local p=Effect.CreateEffect(c)
	p:SetType(EFFECT_TYPE_SINGLE)
	p:SetCode(EFFECT_PIERCE)
	c:RegisterEffect(p)
	local e=OC.trig(c,id,EVENT_BATTLE_DAMAGE,function(e,tp,eg,ep) return ep~=tp end,nil,function(e,tp) OC.add(tp,1) end,true)
	e:SetCountLimit(1)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
