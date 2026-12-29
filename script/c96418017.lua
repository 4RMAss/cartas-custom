-- Escudo de Cristal de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.act(c,{code=EVENT_CHAINING,cost=CR.cost(LOCATION_HAND,CR.is),
   con=function(e,tp,eg,ep,ev) local ok,g=Duel.GetOperationInfo(ev,CATEGORY_DESTROY)
    return ok and g and g:IsExists(function(c) return CR.fu(c) and c:IsControler(tp) and c:IsLocation(LOCATION_MZONE) end,1,nil) end,
   op=function(e,tp) for tc in Duel.GetMatchingGroup(CR.fu,tp,LOCATION_MZONE,0,nil):Iter() do
    local e1=Effect.CreateEffect(e:GetHandler()) e1:SetType(EFFECT_TYPE_SINGLE) e1:SetCode(EFFECT_INDESTRUCTABLE_EFFECT)
    e1:SetValue(1) e1:SetReset(RESETS_STANDARD_PHASE_END) tc:RegisterEffect(e1) end end})
  local function f(x,tp) return CR.fu(x) and x:IsControler(tp) and x:IsLocation(LOCATION_MZONE) and x:IsReason(REASON_BATTLE|REASON_EFFECT) and not x:IsReason(REASON_REPLACE) end
  CR.E(c,{type=EFFECT_TYPE_FIELD|EFFECT_TYPE_CONTINUOUS,code=EFFECT_DESTROY_REPLACE,range=LOCATION_GRAVE,
    tg=function(e,tp,eg,ep,ev,re,r,rp,chk) local h=e:GetHandler()
      if chk==0 then return h:IsAbleToRemove() and eg:IsExists(f,1,nil,tp) end return Duel.SelectEffectYesNo(tp,h,96) end,
    val=function(e,x) return f(x,e:GetHandlerPlayer()) end,
    op=function(e) Duel.Remove(e:GetHandler(),POS_FACEUP,REASON_EFFECT) end})
end
