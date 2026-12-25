-- Eco de Reliquia Rayonix | RAYX-ES013
local s,id=GetID(); local SET=0x7F01
function s.initial_effect(c)
 local e1=Effect.CreateEffect(c); e1:SetCategory(CATEGORY_TOHAND); e1:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O); e1:SetCode(EVENT_TO_GRAVE); e1:SetProperty(EFFECT_FLAG_DELAY); e1:SetCountLimit(1,id); e1:SetCondition(s.con); e1:SetTarget(s.tg); e1:SetOperation(s.op); c:RegisterEffect(e1)
end
function s.con(e,tp,eg,ep,ev,re,r,rp) local c=e:GetHandler(); return c:IsPreviousLocation(LOCATION_ONFIELD) and (c:IsReason(REASON_BATTLE) or c:IsReason(REASON_EFFECT)) end
function s.filter(c) return c:IsSetCard(SET) and c:IsLevel(4) and not c:IsCode(id) and c:IsAbleToHand() end
function s.tg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(s.filter,tp,LOCATION_GRAVE,0,1,nil) end; Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_GRAVE) end
function s.op(e,tp) Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND); local g=Duel.SelectMatchingCard(tp,s.filter,tp,LOCATION_GRAVE,0,1,1,nil); if #g>0 then Duel.SendtoHand(g,nil,REASON_EFFECT); Duel.ConfirmCards(1-tp,g) end end
