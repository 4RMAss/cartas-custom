-- Dragón Lunar de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.synchro(c)
  CR.E(c,{desc=0,type=EFFECT_TYPE_IGNITION,range=LOCATION_MZONE,hopt=1,con=function(e) return CR.stars(e:GetHandlerPlayer())<3 end,
   tg=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(Card.IsCanChangePosition,tp,0,LOCATION_MZONE,1,nil) end end,
   op=function(e,tp) local g=Duel.SelectMatchingCard(tp,Card.IsCanChangePosition,tp,0,LOCATION_MZONE,1,1,nil)
   Duel.ChangePosition(g,POS_FACEUP_DEFENSE,POS_FACEUP_DEFENSE,POS_FACEUP_ATTACK,POS_FACEUP_ATTACK) end})
  CR.E(c,{desc=0,type=EFFECT_TYPE_QUICK_O,code=EVENT_FREE_CHAIN,range=LOCATION_MZONE,hopt=1,con=function(e) return CR.stars(e:GetHandlerPlayer())>=3 end,
   tg=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(Card.IsCanChangePosition,tp,0,LOCATION_MZONE,1,nil) end end,
   op=function(e,tp) local g=Duel.SelectMatchingCard(tp,Card.IsCanChangePosition,tp,0,LOCATION_MZONE,1,1,nil)
   Duel.ChangePosition(g,POS_FACEUP_DEFENSE,POS_FACEUP_DEFENSE,POS_FACEUP_ATTACK,POS_FACEUP_ATTACK) local tc=g:GetFirst() if tc and tc:IsFaceup() then for _,code in ipairs({EFFECT_DISABLE,EFFECT_DISABLE_EFFECT}) do local x=Effect.CreateEffect(e:GetHandler()) x:SetType(EFFECT_TYPE_SINGLE) x:SetCode(code) x:SetReset(RESET_EVENT|RESETS_STANDARD|RESET_PHASE|PHASE_END) tc:RegisterEffect(x) end end end})
end
