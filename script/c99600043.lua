-- Oathfallen Bastion Angel
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	c:EnableReviveLimit()
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,OC.SET),1,99)
	OC.field(c,LOCATION_MZONE,EFFECT_CANNOT_SELECT_BATTLE_TARGET,0,LOCATION_MZONE,nil,function(e,c) return c~=e:GetHandler() and OC.fmon(c) end,function(e) return e:GetHandler():IsDefensePos() end)
	local d=Effect.CreateEffect(c)
	d:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
	d:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
	d:SetRange(LOCATION_MZONE)
	d:SetCode(EFFECT_DESTROY_REPLACE)
	d:SetCountLimit(1)
	d:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return not e:GetHandler():IsReason(REASON_REPLACE) and OC.can(tp,2) end
		if Duel.SelectEffectYesNo(tp,e:GetHandler(),96) then OC.pay(tp,2) return true end
		return false
	end)
	c:RegisterEffect(d)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
