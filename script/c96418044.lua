-- Carrera de Cometas de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.act(c,{tg=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(CR.fu,tp,LOCATION_MZONE,0,1,nil) end end,
   op=function(e,tp) local tc=Duel.SelectMatchingCard(tp,CR.fu,tp,LOCATION_MZONE,0,1,1,nil):GetFirst() if not tc then return end
   local e1=Effect.CreateEffect(e:GetHandler()) e1:SetType(EFFECT_TYPE_SINGLE) e1:SetCode(EFFECT_UPDATE_ATTACK)
   e1:SetValue(CR.stars(tp)*200) e1:SetReset(RESETS_STANDARD_PHASE_END) tc:RegisterEffect(e1)
    local e2=Effect.CreateEffect(e:GetHandler()) e2:SetType(EFFECT_TYPE_SINGLE) e2:SetCode(EFFECT_INDESTRUCTABLE_BATTLE)
    e2:SetValue(1) e2:SetReset(RESETS_STANDARD_PHASE_END) tc:RegisterEffect(e2) end})
end
