-- Seraph Choir Grace
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	c:SetUniqueOnField(1,0,id)
	SC.act(c)
	SC.field(c,LOCATION_SZONE,EFFECT_INDESTRUCTABLE_EFFECT,LOCATION_MZONE,0,function(e,c) return c:IsSetCard(SC.SET) and c:IsType(TYPE_SYNCHRO) end,aux.indoval)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e:SetCode(EVENT_PHASE+PHASE_STANDBY)
	e:SetRange(LOCATION_SZONE)
	e:SetCountLimit(1)
	e:SetCondition(function(e,tp) return Duel.GetTurnPlayer()==tp end)
	e:SetOperation(function(e,tp)
		if Duel.CheckLPCost(tp,500) and Duel.SelectYesNo(tp,aux.Stringid(id,0)) then Duel.PayLPCost(tp,500)
		else Duel.Destroy(e:GetHandler(),REASON_COST) end
	end)
	c:RegisterEffect(e)
	SC.flush()
end
s.listed_series={SC.SET}
