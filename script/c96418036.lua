-- Dragón Satélite de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.synban(c)
  CR.proc(c,function(tp) return Duel.IsExistingMatchingCard(CR.fu,tp,LOCATION_MZONE,0,1,nil) end,1)
  CR.E(c,{desc=0,type=EFFECT_TYPE_IGNITION,range=LOCATION_MZONE,opt=true,op=function(e,tp) local h=e:GetHandler()
    if not h:IsRelateToEffect(e) or h:IsFacedown() then return end
    local t={1,2} if h:GetLevel()>1 then t[#t+1]=-1 end if h:GetLevel()>2 then t[#t+1]=-2 end
    local e1=Effect.CreateEffect(h) e1:SetType(EFFECT_TYPE_SINGLE) e1:SetCode(EFFECT_UPDATE_LEVEL)
    e1:SetValue(Duel.AnnounceNumber(tp,table.unpack(t))) e1:SetReset(RESET_EVENT|RESETS_STANDARD_DISABLE) h:RegisterEffect(e1) end})
end
