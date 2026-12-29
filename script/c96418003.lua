-- Cantante Chispa Polar de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.synban(c)
  CR.proc(c,function(tp) return Duel.GetFieldGroupCount(tp,LOCATION_MZONE,0)==0 end,2)
  local t,o=CR.banish(LOCATION_DECK,CR.is) CR.onsummon(c,t,o,1,true)
end
