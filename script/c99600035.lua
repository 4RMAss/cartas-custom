-- Oathfallen Unholy Pact
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	c:SetUniqueOnField(1,0,id)
	OC.act(c)
	OC.field(c,LOCATION_SZONE,EFFECT_INDESTRUCTABLE_EFFECT,LOCATION_MZONE,0,function(e,c) return c:IsSetCard(OC.SET) and c:IsType(TYPE_SYNCHRO) end,aux.indoval)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e:SetCode(EVENT_PHASE+PHASE_STANDBY)
	e:SetRange(LOCATION_SZONE)
	e:SetCountLimit(1)
	e:SetCondition(function(e,tp) return Duel.GetTurnPlayer()==tp end)
	e:SetOperation(function(e,tp)
		if Duel.IsCanRemoveCounter(tp,1,0,OC.CT,1,REASON_COST) then Duel.RemoveCounter(tp,1,0,OC.CT,1,REASON_COST)
		else Duel.Destroy(e:GetHandler(),REASON_COST) end
	end)
	c:RegisterEffect(e)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
