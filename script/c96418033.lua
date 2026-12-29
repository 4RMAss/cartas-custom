-- Cantante Eco Sideral de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  local t2,o2=CR.add(LOCATION_DECK,function(x) return CR.is(x) and x:IsType(TYPE_TRAP) end)
  CR.E(c,{desc=1,type=EFFECT_TYPE_SINGLE|EFFECT_TYPE_TRIGGER_O,code=EVENT_REMOVE,prop=EFFECT_FLAG_DELAY,hopt=2,tg=t2,op=o2})
  CR.synban(c)
  CR.onremove(c,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(function(c) return c:IsAttackPos() and c:IsCanChangePosition() end,tp,0,LOCATION_MZONE,1,nil) end end,
   function(e,tp) local g=Duel.SelectMatchingCard(tp,function(c) return c:IsAttackPos() and c:IsCanChangePosition() end,tp,0,LOCATION_MZONE,1,1,nil)
   Duel.ChangePosition(g,POS_FACEUP_DEFENSE) end,1)
end
