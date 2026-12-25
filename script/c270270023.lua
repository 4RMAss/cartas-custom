-- Oso Estático de la Selva | ES023
local s,id=GetID(); local V=0x1A1
function s.initial_effect(c)
 local e1=Effect.CreateEffect(c); e1:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_O); e1:SetCode(EVENT_ATTACK_ANNOUNCE); e1:SetRange(LOCATION_HAND); e1:SetCondition(s.spcon); e1:SetCost(s.spcost); e1:SetTarget(s.sptg); e1:SetOperation(s.spop); c:RegisterEffect(e1)
 local e2=Effect.CreateEffect(c); e2:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O); e2:SetCode(EVENT_CHANGE_POS); e2:SetProperty(EFFECT_FLAG_DELAY); e2:SetCountLimit(1,{id,1}); e2:SetCondition(s.vcon); e2:SetOperation(s.vop); c:RegisterEffect(e2)
end
function s.spcon(e,tp) local a=Duel.GetAttacker(); local d=Duel.GetAttackTarget(); return a and a:IsControler(1-tp) and d and d:IsControler(tp) and d:IsSetCard(0x7F01) end
function s.spcost(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return true end; e:SetLabelObject(Duel.GetAttackTarget()) end
function s.sptg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and e:GetHandler():IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP_DEFENSE) end end
function s.spop(e,tp)
 local c=e:GetHandler()
 local d=e:GetLabelObject()
 if Duel.SpecialSummon(c,0,tp,tp,false,false,POS_FACEUP_DEFENSE)>0 then
  -- Protege a Oso Estático durante ese Damage Step.
  local e1=Effect.CreateEffect(c)
  e1:SetType(EFFECT_TYPE_SINGLE)
  e1:SetCode(EFFECT_INDESTRUCTABLE_BATTLE)
  e1:SetValue(1)
  e1:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_DAMAGE)
  c:RegisterEffect(e1)
  if d and d:IsRelateToBattle() then Duel.ChangeAttackTarget(c) end
 end
end
function s.vcon(e,tp) return e:GetHandler():IsPosition(POS_FACEUP_ATTACK) or e:GetHandler():IsPosition(POS_FACEUP_DEFENSE) end
function s.vop(e,tp) local c=e:GetHandler(); if c:GetFlagEffect(id)>0 then return end; c:RegisterFlagEffect(id,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END,0,1); local sc=Duel.GetFieldCard(tp,LOCATION_FZONE,0); if sc and sc:IsFaceup() and sc:IsCode(270270001) and sc:GetCounter(V)<5 then sc:AddCounter(V,1); return end; local g=Duel.GetMatchingGroup(function(x)return x:IsFaceup() and x:IsCode(270270007) end,tp,LOCATION_SZONE,0,nil); local tc=g:GetFirst(); if tc and tc:GetCounter(V)<3 then tc:AddCounter(V,1) end end
