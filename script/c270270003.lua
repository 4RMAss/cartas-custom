-- Rayonix Chispa | RAYX-ES003
local s,id=GetID()
local SET=0x7F01
function s.initial_effect(c)
 local e1=Effect.CreateEffect(c); e1:SetCategory(CATEGORY_TOHAND+CATEGORY_SEARCH); e1:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O); e1:SetCode(EVENT_SUMMON_SUCCESS); e1:SetProperty(EFFECT_FLAG_DELAY); e1:SetTarget(s.thtg); e1:SetOperation(s.thop); c:RegisterEffect(e1)
 local e1b=e1:Clone(); e1b:SetCode(EVENT_SPSUMMON_SUCCESS); c:RegisterEffect(e1b)
 local e2=Effect.CreateEffect(c); e2:SetCategory(CATEGORY_SPECIAL_SUMMON); e2:SetType(EFFECT_TYPE_IGNITION); e2:SetRange(LOCATION_MZONE); e2:SetCountLimit(1,id); e2:SetTarget(s.sptg); e2:SetOperation(s.spop); c:RegisterEffect(e2)
 local e3=Effect.CreateEffect(c); e3:SetType(EFFECT_TYPE_FIELD); e3:SetCode(EFFECT_INDESTRUCTABLE_EFFECT); e3:SetRange(LOCATION_MZONE); e3:SetTargetRange(LOCATION_MZONE,0); e3:SetTarget(function(e,tc) return tc:IsSetCard(SET) end); e3:SetValue(s.indval); e3:SetCondition(function(e) return e:GetHandler():IsDefensePos() end); c:RegisterEffect(e3)
end
function s.thfilter(c) return (c:IsCode(24094653) or (c:IsType(TYPE_SPELL+TYPE_TRAP) and c:IsSetCard(SET))) and c:IsAbleToHand() end
function s.thtg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(s.thfilter,tp,LOCATION_DECK,0,1,nil) end; Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_DECK) end
function s.thop(e,tp) Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND); local g=Duel.SelectMatchingCard(tp,s.thfilter,tp,LOCATION_DECK,0,1,1,nil); if #g>0 then Duel.SendtoHand(g,nil,REASON_EFFECT); Duel.ConfirmCards(1-tp,g) end end
function s.spfilter(c,e,tp,ec) return c:IsSetCard(SET) and c:IsLevelBelow(4) and not c:IsCode(id) and c:IsCanBeSpecialSummoned(e,0,tp,false,false) end
function s.sptg(e,tp,eg,ep,ev,re,r,rp,chk) local c=e:GetHandler(); if chk==0 then return c:IsCanChangePosition() and Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and Duel.IsExistingMatchingCard(s.spfilter,tp,LOCATION_HAND+LOCATION_GRAVE,0,1,nil,e,tp,c) end; Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_HAND+LOCATION_GRAVE) end
function s.spop(e,tp)
 local c=e:GetHandler()
 -- Cambia la posicion si Chispa sigue boca arriba en el Campo.
 -- No se cancela el resto del efecto si el motor no confirma el cambio.
 if c:IsFaceup() and c:IsLocation(LOCATION_MZONE) then
  if c:IsAttackPos() then
   Duel.ChangePosition(c,POS_FACEUP_DEFENSE)
  elseif c:IsDefensePos() then
   Duel.ChangePosition(c,POS_FACEUP_ATTACK)
  end
 end
 -- Despues del cambio, permite Invocar 1 Rayonix de Nivel 4 o menor.
 if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end
 Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
 local g=Duel.SelectMatchingCard(tp,s.spfilter,tp,LOCATION_HAND+LOCATION_GRAVE,0,1,1,nil,e,tp,c)
 if #g>0 then
  Duel.SpecialSummon(g,0,tp,tp,false,false,POS_FACEUP_ATTACK)
 end
end
function s.indval(e,re,rp) return rp==1-e:GetHandlerPlayer() end
