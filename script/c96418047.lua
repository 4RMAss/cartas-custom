-- Puente de Luz de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.act(c,{hopt=1,tg=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(function(c) return CR.fu(c) and c:HasLevel() end,tp,LOCATION_MZONE,0,1,nil) end end,
   op=function(e,tp) local tc=Duel.SelectMatchingCard(tp,function(c) return CR.fu(c) and c:HasLevel() end,tp,LOCATION_MZONE,0,1,1,nil):GetFirst() if not tc then return end
   local t={1,2} if tc:GetLevel()>1 then t[#t+1]=-1 end if tc:GetLevel()>2 then t[#t+1]=-2 end
   local e1=Effect.CreateEffect(e:GetHandler()) e1:SetType(EFFECT_TYPE_SINGLE) e1:SetCode(EFFECT_UPDATE_LEVEL)
   e1:SetValue(Duel.AnnounceNumber(tp,table.unpack(t))) e1:SetReset(RESET_EVENT|RESETS_STANDARD) tc:RegisterEffect(e1)
    local function back(x) return CR.fu(x) and x:IsType(TYPE_TUNER) and x:IsAbleToHand() end
    if Duel.IsExistingMatchingCard(back,tp,LOCATION_REMOVED,0,1,nil) and Duel.SelectYesNo(tp,aux.Stringid(e:GetHandler():GetOriginalCode(),0)) then
      local g=Duel.SelectMatchingCard(tp,back,tp,LOCATION_REMOVED,0,1,1,nil) Duel.SendtoHand(g,nil,REASON_EFFECT) end end})
end
