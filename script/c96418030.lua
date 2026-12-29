-- Dragón Cosmos de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.synchro(c)
  CR.E(c,{desc=0,type=EFFECT_TYPE_IGNITION,range=LOCATION_MZONE,opt=true,cost=CR.back(1),op=function(e) local c=e:GetHandler()
   if not c:IsRelateToEffect(e) then return end local e1=Effect.CreateEffect(c) e1:SetType(EFFECT_TYPE_SINGLE)
   e1:SetCode(EFFECT_EXTRA_ATTACK_MONSTER) e1:SetValue(1) e1:SetReset(RESETS_STANDARD_DISABLE_PHASE_END) c:RegisterEffect(e1) end})
  CR.E(c,{type=EFFECT_TYPE_IGNITION,range=LOCATION_MZONE,opt=true,con=CR.has(5),tg=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(function(c) return CR.mon(c) and c:IsAbleToRemove() end,tp,LOCATION_DECK,0,1,nil) and Duel.GetFieldGroupCount(tp,0,LOCATION_ONFIELD)>0 end end,op=function(e,tp) local g=Duel.SelectMatchingCard(tp,function(c) return CR.mon(c) and c:IsAbleToRemove() end,tp,LOCATION_DECK,0,1,1,nil) if Duel.Remove(g,POS_FACEUP,REASON_EFFECT)>0 then Duel.Destroy(Duel.SelectMatchingCard(tp,aux.TRUE,tp,0,LOCATION_ONFIELD,1,1,nil),REASON_EFFECT) end end})
end
