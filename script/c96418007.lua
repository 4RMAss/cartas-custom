-- Dragón Eclipse de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  local t,o=CR.draw(1)
  CR.E(c,{desc=0,type=EFFECT_TYPE_IGNITION,range=LOCATION_MZONE,hopt=1,cost=CR.cost(LOCATION_HAND,CR.is),tg=t,op=o})
end
