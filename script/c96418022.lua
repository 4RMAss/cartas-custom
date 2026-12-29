-- Dragón Quásar Menor de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.synchro(c)
  CR.E(c,{desc=0,type=EFFECT_TYPE_IGNITION,range=LOCATION_MZONE,opt=true,cost=CR.cost(LOCATION_HAND,CR.is),
   op=function(e,tp) Duel.Damage(1-tp,800,REASON_EFFECT) end})
  CR.E(c,{type=EFFECT_TYPE_QUICK_O,code=EVENT_CHAINING,range=LOCATION_MZONE,opt=true,con=function(e,tp,eg,ep,ev,re,r,rp) return CR.stars(tp)>=3 and rp~=tp and re:IsActiveType(TYPE_MONSTER) and Duel.IsChainDisablable(ev) end,cost=CR.back(1),op=function(e,tp,eg,ep,ev) Duel.NegateEffect(ev) end})
end
