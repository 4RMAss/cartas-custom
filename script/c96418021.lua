-- Dragón Pléyade de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.synchro(c)
  local t,o=CR.add(LOCATION_REMOVED,CR.is) CR.onsynchro(c,t,o)
  local t,o=CR.summon(LOCATION_REMOVED,function(c) return CR.mon(c) and c:IsLevelBelow(4) end) CR.E(c,{type=EFFECT_TYPE_IGNITION,range=LOCATION_MZONE,con=function(e) return CR.stars(e:GetHandlerPlayer())>=2 and e:GetHandler():GetFlagEffect(96418021)==0 end,tg=t,
    op=function(e,tp,eg,ep,ev,re,r,rp) e:GetHandler():RegisterFlagEffect(96418021,RESET_EVENT|RESETS_STANDARD,0,1) o(e,tp,eg,ep,ev,re,r,rp) end})
end
