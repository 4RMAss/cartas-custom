-- Dragón Destello de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  local t,o=CR.draw(1) CR.onremove(c,t,o,1)
  CR.E(c,{desc=0,type=EFFECT_TYPE_QUICK_O,code=EVENT_PRE_DAMAGE_CALCULATE,prop=EFFECT_FLAG_DAMAGE_STEP|EFFECT_FLAG_DAMAGE_CAL,range=LOCATION_HAND,
   con=function(e,tp) local bc=Duel.GetBattleMonster(tp) return bc and CR.fu(bc) end,cost=CR.selfban,
   op=function(e,tp) local bc=Duel.GetBattleMonster(tp) if not bc then return end
   local e1=Effect.CreateEffect(e:GetHandler()) e1:SetType(EFFECT_TYPE_SINGLE) e1:SetCode(EFFECT_INDESTRUCTABLE_BATTLE)
   e1:SetValue(1) e1:SetReset(RESET_EVENT|RESETS_STANDARD|RESET_PHASE|PHASE_DAMAGE) bc:RegisterEffect(e1) end})
end
