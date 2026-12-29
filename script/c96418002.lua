-- Cantante del Cometa Gemelo de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.synban(c)
  CR.E(c,{type=EFFECT_TYPE_SINGLE,code=EFFECT_UPDATE_ATTACK,prop=EFFECT_FLAG_SINGLE_RANGE,range=LOCATION_MZONE,con=CR.has(1),val=300})
  local t,o=CR.add(LOCATION_DECK,CR.st) CR.onremove(c,t,o,1)
  CR.proc(c,function(tp) return CR.stars(tp)>=1 end,2)
end
