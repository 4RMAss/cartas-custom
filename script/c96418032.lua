-- Cantante Brújula Astral de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.proc(c,function(tp) return Duel.IsExistingMatchingCard(CR.fu,tp,LOCATION_MZONE,0,1,nil) end,1)
  CR.synban(c)
  local t,o=CR.add(LOCATION_REMOVED,function(c) return CR.mon(c) and c:IsLevelBelow(2) end) CR.onsummon(c,t,o)
end
