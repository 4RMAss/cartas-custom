-- Trampa de Resorte Rayonix
local s,id=GetID()
local SET=0x7F01
local P=0x1A2
function s.initial_effect(c)
 local e=Effect.CreateEffect(c)
 e:SetCategory(CATEGORY_POSITION+CATEGORY_COUNTER)
 e:SetType(EFFECT_TYPE_ACTIVATE)
 e:SetCode(EVENT_ATTACK_ANNOUNCE)
 e:SetCondition(s.con)
 e:SetTarget(s.tg)
 e:SetOperation(s.op)
 c:RegisterEffect(e)
end
function s.con(e,tp)
 local tc=Duel.GetAttacker()
 return tc~=nil and tc:IsControler(1-tp)
end
function s.tg(e,tp,eg,ep,ev,re,r,rp,chk)
 local tc=Duel.GetAttacker()
 if chk==0 then
  return tc~=nil and tc:IsAttackPos() and tc:IsCanChangePosition()
 end
 Duel.SetOperationInfo(0,CATEGORY_POSITION,tc,1,0,0)
 Duel.SetOperationInfo(0,CATEGORY_COUNTER,tc,1,0,P)
end
function s.rayfilter(c)
 return c:IsFaceup() and c:IsSetCard(SET) and c:IsCanChangePosition()
end
function s.op(e,tp)
 local tc=Duel.GetAttacker()
 if not tc or not tc:IsRelateToBattle() or not tc:IsFaceup() or not tc:IsLocation(LOCATION_MZONE) then return end
 if Duel.ChangePosition(tc,POS_FACEUP_DEFENSE)==0 then return end
 if not tc:IsFaceup() or not tc:IsLocation(LOCATION_MZONE) then return end
 -- Permit on the affected monster, independent of the Normal Trap.
 if not tc:IsCanAddCounter(P,1) then
  local ep=Effect.CreateEffect(e:GetHandler())
  ep:SetType(EFFECT_TYPE_SINGLE)
  ep:SetCode(EFFECT_COUNTER_PERMIT+P)
  ep:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
  ep:SetValue(LOCATION_MZONE)
  ep:SetReset(RESET_EVENT+RESETS_STANDARD)
  tc:RegisterEffect(ep)
 end
 if not tc:AddCounter(P,1) then return end
 local g=Duel.GetMatchingGroup(s.rayfilter,tp,LOCATION_MZONE,0,nil)
 if #g==0 or not Duel.SelectYesNo(tp,aux.Stringid(id,0)) then return end
 Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_POSCHANGE)
 local sc=g:Select(tp,1,1,nil):GetFirst()
 if sc then
  Duel.ChangePosition(sc,POS_FACEUP_DEFENSE,POS_FACEUP_DEFENSE,POS_FACEUP_ATTACK,POS_FACEUP_ATTACK)
 end
end
