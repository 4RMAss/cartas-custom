-- Seraph Choir Candle
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local e=SC.trig(c,id,EVENT_SUMMON_SUCCESS,nil,nil,function(e,tp) Duel.Recover(tp,300*Duel.GetMatchingGroupCount(SC.fmon,tp,LOCATION_MZONE,0,nil),REASON_EFFECT) end,true)
 e:SetCountLimit(1,id)
 local e2=Effect.CreateEffect(c)
 e2:SetType(EFFECT_TYPE_FIELD)
 e2:SetCode(EFFECT_SPSUMMON_PROC)
 e2:SetProperty(EFFECT_FLAG_UNCOPYABLE)
 e2:SetRange(LOCATION_HAND)
 e2:SetCountLimit(1,{id,1})
 e2:SetCondition(function(e,c)
 if c==nil then return true end
 local tp=c:GetControler()
 return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and Duel.GetFieldGroupCount(tp,LOCATION_MZONE,0)==0
 end)
 c:RegisterEffect(e2)
 SC.flush()
end
s.listed_series={SC.SET}
