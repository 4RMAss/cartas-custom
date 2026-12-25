-- Tigre-Colmillo Voltaico Rayonix | ES022
local s,id=GetID()
function s.initial_effect(c)
 local e1=Effect.CreateEffect(c); e1:SetCategory(CATEGORY_TOHAND+CATEGORY_SEARCH); e1:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O); e1:SetCode(EVENT_SUMMON_SUCCESS); e1:SetProperty(EFFECT_FLAG_DELAY); e1:SetCountLimit(1,id); e1:SetTarget(s.thtg); e1:SetOperation(s.thop); c:RegisterEffect(e1); local e1b=e1:Clone(); e1b:SetCode(EVENT_SPSUMMON_SUCCESS); c:RegisterEffect(e1b)
 local e2=Effect.CreateEffect(c); e2:SetCategory(CATEGORY_POSITION+CATEGORY_ATKCHANGE); e2:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_O); e2:SetCode(EVENT_ATTACK_ANNOUNCE); e2:SetRange(LOCATION_MZONE); e2:SetCountLimit(1,{id,1}); e2:SetCondition(s.atcon); e2:SetTarget(s.attg); e2:SetOperation(s.atop); c:RegisterEffect(e2)
end
function s.thf(c) return c:IsSetCard(0x7F01) and c:IsLevelBelow(4) and c:IsMonster() and c:IsAbleToHand() end
function s.thtg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(s.thf,tp,LOCATION_DECK,0,1,nil) end; Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_DECK) end
function s.thop(e,tp) Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND); local g=Duel.SelectMatchingCard(tp,s.thf,tp,LOCATION_DECK,0,1,1,nil); if #g>0 then Duel.SendtoHand(g,nil,REASON_EFFECT); Duel.ConfirmCards(1-tp,g) end end
function s.atcon(e,tp) local c=e:GetHandler(); local a=Duel.GetAttacker(); return a and a~=c and a:IsSetCard(0x7F01) and a:IsControler(tp) and c:IsCanChangePosition() end
function s.attg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return true end; Duel.SetOperationInfo(0,CATEGORY_POSITION,e:GetHandler(),1,0,0) end
function s.atop(e,tp) local c=e:GetHandler(); local a=Duel.GetAttacker(); if a and a:IsFaceup() and c:IsFaceup() and c:IsCanChangePosition() then if Duel.ChangePosition(c,POS_FACEUP_DEFENSE,POS_FACEUP_DEFENSE,POS_FACEUP_ATTACK,POS_FACEUP_ATTACK)==0 then return end; local e1=Effect.CreateEffect(c); e1:SetType(EFFECT_TYPE_SINGLE); e1:SetCode(EFFECT_UPDATE_ATTACK); e1:SetValue(400); e1:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_DAMAGE); a:RegisterEffect(e1) end end
