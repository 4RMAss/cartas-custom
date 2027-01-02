-- Seraph Choir Halo
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.act(c)
	local function f(c,tp) return c:IsControler(tp) and c:IsLocation(LOCATION_MZONE) and SC.fmon(c) and c:IsReason(REASON_BATTLE+REASON_EFFECT) and not c:IsReason(REASON_REPLACE) end
	local g=aux.AND(SC.mon,Card.IsAbleToGrave)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e:SetCode(EFFECT_DESTROY_REPLACE)
	e:SetRange(LOCATION_SZONE)
	e:SetCountLimit(1)
	e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return eg:IsExists(f,1,nil,tp) and SC.has(tp,g,LOCATION_HAND,nil) end
		return Duel.SelectEffectYesNo(tp,e:GetHandler(),96)
	end)
	e:SetValue(function(e,c) return f(c,e:GetHandlerPlayer()) end)
	e:SetOperation(function(e,tp)
		Duel.SendtoGrave(SC.pick(tp,HINTMSG_TOGRAVE,g,LOCATION_HAND,0,nil),REASON_EFFECT+REASON_REPLACE)
	end)
	c:RegisterEffect(e)
	SC.flush()
end
s.listed_series={SC.SET}
