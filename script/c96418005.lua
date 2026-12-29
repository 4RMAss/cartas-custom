-- Dragón Meteoro de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.proc(c,function(tp) return Duel.IsExistingMatchingCard(function(c) return CR.fu(c) and c:IsType(TYPE_TUNER) end,tp,LOCATION_MZONE,0,1,nil) end)
  CR.onremove(c,nil,function(e,tp) Duel.Damage(1-tp,500,REASON_EFFECT) end,1)
  CR.synban(c)
end
