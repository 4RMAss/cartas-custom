-- Oathfallen Black Blade
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	aux.AddEquipProcedure(c,nil,aux.FilterBoolFunction(Card.IsSetCard,OC.SET))
	local a=Effect.CreateEffect(c)
	a:SetType(EFFECT_TYPE_EQUIP)
	a:SetCode(EFFECT_UPDATE_ATTACK)
	a:SetValue(500)
	c:RegisterEffect(a)
	local d=Effect.CreateEffect(c)
	d:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	d:SetCode(EVENT_BATTLE_DESTROYING)
	d:SetRange(LOCATION_SZONE)
	d:SetOperation(function(e,tp,eg) local q=e:GetHandler():GetEquipTarget() if q and eg:IsContains(q) then OC.add(tp,1) end end)
	c:RegisterEffect(d)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
