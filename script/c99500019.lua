-- Seraph Choir Dove
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_FIELD)
	e:SetProperty(EFFECT_FLAG_UNCOPYABLE)
	e:SetCode(EFFECT_SPSUMMON_PROC)
	e:SetRange(LOCATION_HAND)
	e:SetCondition(function(e,c)
		if c==nil then return true end
		local tp=c:GetControler()
		return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and SC.has(tp,function(c) return SC.fmon(c) and c:IsType(TYPE_SYNCHRO) end,LOCATION_MZONE,nil)
	end)
	c:RegisterEffect(e)
	SC.trig(c,id,EVENT_BATTLE_DESTROYED,nil,nil,function(e,tp)
		SC.player(e:GetHandler(),tp,EFFECT_AVOID_BATTLE_DAMAGE,nil,1,RESET_PHASE+PHASE_END)
	end,true)
	SC.flush()
end
s.listed_series={SC.SET}
