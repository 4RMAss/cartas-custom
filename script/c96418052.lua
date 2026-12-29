-- Lazo del Destino de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  local t,o=CR.summon(LOCATION_HAND|LOCATION_DECK,CR.tuner)
  CR.act(c,{code=EVENT_BATTLE_DAMAGE,hopt=1,prop=EFFECT_FLAG_DAMAGE_STEP,con=function(e,tp,eg,ep) return ep==tp end,tg=t,op=o})
end
