-- Sincronía Estelar de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  local t,o=CR.summon(LOCATION_GRAVE|LOCATION_HAND,CR.tuner)
  CR.act(c,{tg=t,op=o,hopt=1})
end
