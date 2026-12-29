-- Dragón Solsticio de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  local t,o=CR.add(LOCATION_DECK,CR.tuner) local _,b=CR.banish(LOCATION_DECK,CR.is)
  CR.onsummon(c,t,function(e,tp) o(e,tp) b(e,tp) end,1,true)
end
