-- Dragón Órbita de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  local t,o=CR.add(LOCATION_REMOVED,CR.mon) CR.onsummon(c,t,o,1,true)
end
