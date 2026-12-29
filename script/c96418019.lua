-- Dragón Prisma de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.synchro(c)
  local t,o=CR.banish(LOCATION_DECK,CR.is) CR.onsynchro(c,t,o)
  local t,o=CR.draw(1) CR.E(c,{type=EFFECT_TYPE_IGNITION,range=LOCATION_MZONE,opt=true,con=CR.has(2),cost=CR.cost(LOCATION_GRAVE,CR.mon),tg=t,op=o})
end
