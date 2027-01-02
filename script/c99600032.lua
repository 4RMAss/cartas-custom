-- Oathfallen Seal Breaker
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local tg,op=OC.pick1(Card.IsSpellTrap,0,LOCATION_ONFIELD,function(e,tp,tc) Duel.Destroy(tc,REASON_EFFECT) end,HINTMSG_DESTROY)
	local e=OC.act(c,nil,nil,tg,op)
	e:SetProperty(EFFECT_FLAG_CARD_TARGET)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
