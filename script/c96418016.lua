-- Eclipse Total de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.act(c,{code=EVENT_ATTACK_ANNOUNCE,con=function(e,tp) return Duel.GetAttacker():IsControler(1-tp) end,cost=CR.cost(LOCATION_GRAVE,CR.is),
   op=function() Duel.NegateAttack() Duel.SkipPhase(Duel.GetTurnPlayer(),PHASE_BATTLE,RESET_PHASE|PHASE_BATTLE_STEP,1) end})
  local function f(x,tp) return CR.fu(x) and x:IsControler(tp) and x:IsLocation(LOCATION_MZONE) and x:IsReason(REASON_BATTLE|REASON_EFFECT) and not x:IsReason(REASON_REPLACE) end
  CR.E(c,{type=EFFECT_TYPE_FIELD|EFFECT_TYPE_CONTINUOUS,code=EFFECT_DESTROY_REPLACE,range=LOCATION_GRAVE,
    tg=function(e,tp,eg,ep,ev,re,r,rp,chk) local h=e:GetHandler()
      if chk==0 then return h:IsAbleToRemove() and eg:IsExists(f,1,nil,tp) end return Duel.SelectEffectYesNo(tp,h,96) end,
    val=function(e,x) return f(x,e:GetHandlerPlayer()) end,
    op=function(e) Duel.Remove(e:GetHandler(),POS_FACEUP,REASON_EFFECT) end})
end
