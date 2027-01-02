-- Seraph Choir Guardian
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.proc(c,id,function(tp) return Duel.GetFieldGroupCount(tp,LOCATION_MZONE,0)<Duel.GetFieldGroupCount(tp,0,LOCATION_MZONE) end)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetType(EFFECT_TYPE_SINGLE)
	e:SetProperty(EFFECT_FLAG_UNCOPYABLE)
	e:SetCode(EFFECT_SUMMON_PROC)
	e:SetCondition(function(e,c,minc)
		if c==nil then return true end
		local tp=c:GetControler()
		return minc==0 and Duel.GetLocationCount(tp,LOCATION_MZONE)>0
			and Duel.GetFieldGroupCount(tp,LOCATION_MZONE,0)<Duel.GetFieldGroupCount(tp,0,LOCATION_MZONE)
	end)
	e:SetValue(SUMMON_TYPE_NORMAL)
	c:RegisterEffect(e)
	SC.flush()
end
s.listed_series={SC.SET}
