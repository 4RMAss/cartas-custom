-- Dragón Equinoccio de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  local t,o=CR.add(LOCATION_GRAVE,CR.mon) CR.onremove(c,t,o,1)
  CR.synban(c)
end
