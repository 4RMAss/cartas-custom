-- Cantante Nebulosa Dormida de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.synban(c)
  CR.E(c,{desc=0,type=EFFECT_TYPE_QUICK_O,code=EVENT_ATTACK_ANNOUNCE,range=LOCATION_HAND,
   con=function(e,tp) return Duel.GetAttacker():IsControler(1-tp) end,cost=CR.selfban,op=function() Duel.NegateAttack() end})
end
