-- Centinela de Arco Rayonix | RAYX-ES010
local s,id=GetID(); local CP=0x1A2
function s.initial_effect(c)
 local e1=Effect.CreateEffect(c); e1:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O); e1:SetCode(EVENT_SUMMON_SUCCESS); e1:SetProperty(EFFECT_FLAG_DELAY); e1:SetTarget(s.postg); e1:SetOperation(s.posop); c:RegisterEffect(e1)
 local e2=Effect.CreateEffect(c); e2:SetType(EFFECT_TYPE_SINGLE); e2:SetCode(EFFECT_UPDATE_ATTACK); e2:SetCondition(s.atkcon); e2:SetValue(400); c:RegisterEffect(e2)
end
function s.posfilter(c) return c:IsFaceup() and c:IsCanChangePosition() end
function s.postg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(s.posfilter,tp,LOCATION_MZONE,LOCATION_MZONE,1,nil) end; Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_POSCHANGE); Duel.SelectTarget(tp,s.posfilter,tp,LOCATION_MZONE,LOCATION_MZONE,1,1,nil) end
function s.posop(e,tp) local tc=Duel.GetFirstTarget(); if tc and tc:IsRelateToEffect(e) and tc:IsFaceup() then Duel.ChangePosition(tc,POS_FACEUP_DEFENSE) end end
function s.atkcon(e) local c=e:GetHandler(); local bt=c:GetBattleTarget(); return bt and bt:GetCounter(CP)>0 end
