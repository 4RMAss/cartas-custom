-- Dragón Púlsar de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  local t,o=CR.destroyst()
  CR.E(c,{desc=0,type=EFFECT_TYPE_IGNITION,range=LOCATION_MZONE,tg=t,op=o,cost=function(e,tp,eg,ep,ev,re,r,rp,chk)
   if chk==0 then return e:GetHandler():IsReleasable() end Duel.Release(e:GetHandler(),REASON_COST) end})
end
