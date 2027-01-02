-- Seraph Choir Chime
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local e=SC.trig(c,id,EVENT_BE_MATERIAL,function(e,tp,eg,ep,ev,re,r) return e:GetHandler():IsLocation(LOCATION_GRAVE) and r==REASON_SYNCHRO end,
	nil,function(e,tp) Duel.Recover(tp,800,REASON_EFFECT) end,true)
 e:SetCountLimit(1,id)
 local e2=Effect.CreateEffect(c)
 e2:SetType(EFFECT_TYPE_IGNITION)
 e2:SetRange(LOCATION_MZONE)
 e2:SetCountLimit(1,{id,1})
 e2:SetOperation(function(e,tp)
 local c=e:GetHandler()
 if not c:IsFaceup() or not c:IsRelateToEffect(e) then return end
 local v=1
 if c:GetLevel()>1 and not Duel.SelectYesNo(tp,aux.Stringid(id,1)) then v=-1 end
 SC.give(c,c,EFFECT_UPDATE_LEVEL,v,RESET_PHASE+PHASE_END)
 end)
 c:RegisterEffect(e2)
 SC.flush()
end
s.listed_series={SC.SET}
