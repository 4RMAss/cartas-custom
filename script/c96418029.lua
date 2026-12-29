-- Dragón Firmamento de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.synchro(c)
  CR.E(c,{type=EFFECT_TYPE_SINGLE,code=EFFECT_CANNOT_BE_EFFECT_TARGET,prop=EFFECT_FLAG_SINGLE_RANGE,range=LOCATION_MZONE,con=CR.has(4),val=aux.tgoval})
  for _,code in ipairs({EFFECT_CANNOT_BE_EFFECT_TARGET}) do CR.E(c,{type=EFFECT_TYPE_FIELD,code=code,range=LOCATION_MZONE,trange={LOCATION_MZONE,0},con=CR.has(5),tg=function(e,c) return CR.fu(c) end,val=function(e,re,rp) return rp~=e:GetHandlerPlayer() end}) end
  CR.E(c,{desc=1,type=EFFECT_TYPE_QUICK_O,code=EVENT_CHAINING,range=LOCATION_MZONE,opt=true,prop=EFFECT_FLAG_DAMAGE_STEP|EFFECT_FLAG_DAMAGE_CAL,
    con=function(e,tp,eg,ep,ev,re) return ep~=tp and re:IsActiveType(TYPE_MONSTER) and not e:GetHandler():IsStatus(STATUS_BATTLE_DESTROYED) and Duel.IsChainDisablable(ev) end,
    cost=CR.back(1),op=function(e,tp,eg,ep,ev) Duel.NegateEffect(ev) end})
end
