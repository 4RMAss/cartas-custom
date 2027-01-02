-- Seraph Choir Paladin
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_SINGLE)
	e:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
	e:SetRange(LOCATION_MZONE)
	e:SetCode(EFFECT_UPDATE_ATTACK)
	e:SetCondition(function(e) return SC.has(e:GetHandlerPlayer(),SC.fmon,LOCATION_MZONE,e:GetHandler()) end)
	e:SetValue(300)
	c:RegisterEffect(e)
	local p=Effect.CreateEffect(c)
	p:SetType(EFFECT_TYPE_FIELD)
	p:SetProperty(EFFECT_FLAG_UNCOPYABLE)
	p:SetCode(EFFECT_SPSUMMON_PROC)
	p:SetRange(LOCATION_HAND)
	p:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH)
	p:SetCondition(function(e,c)
		if c==nil then return true end
		local tp=c:GetControler()
		return Duel.GetLocationCount(tp,LOCATION_MZONE)>0
			and SC.has(tp,function(c) return SC.fmon(c) and c:IsType(TYPE_TUNER) end,LOCATION_MZONE,nil)
	end)
	c:RegisterEffect(p)
	SC.flush()
end
s.listed_series={SC.SET}
