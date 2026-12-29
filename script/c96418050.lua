-- Llamado del Cenit de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  local t,o=CR.summon(LOCATION_REMOVED,CR.mon,POS_FACEUP_DEFENSE)
  CR.act(c,{tg=t,op=o})
end
