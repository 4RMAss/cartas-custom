-- Caja-Bateria Rayonix | RAYX-ES008
local s,id=GetID(); local SET=0x7F01; local SUB=270270001; local CV=0x1A1
function s.initial_effect(c)
 local e1=Effect.CreateEffect(c); e1:SetCategory(CATEGORY_COUNTER); e1:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O); e1:SetCode(EVENT_TO_GRAVE); e1:SetCountLimit(1,id); e1:SetCondition(s.ctcon); e1:SetOperation(s.ctop); c:RegisterEffect(e1)
 local e2=Effect.CreateEffect(c); e2:SetCategory(CATEGORY_SPECIAL_SUMMON); e2:SetType(EFFECT_TYPE_IGNITION); e2:SetRange(LOCATION_HAND); e2:SetCountLimit(1,id+100); e2:SetCondition(s.spcon); e2:SetTarget(s.sptg); e2:SetOperation(s.spop); c:RegisterEffect(e2)
end
function s.ctcon(e,tp,eg,ep,ev,re,r,rp) return e:GetHandler():IsPreviousLocation(LOCATION_ONFIELD+LOCATION_HAND) end
function s.ctop(e,tp) local sc=Duel.GetMatchingGroup(function(c) return c:IsFaceup() and c:IsCode(SUB) end,tp,LOCATION_FZONE,0,nil):GetFirst(); if sc and sc:GetCounter(CV)<5 then sc:AddCounter(CV,1) end end
function s.spcon(e,tp) return Duel.IsExistingMatchingCard(function(c) return c:IsFaceup() and c:IsSetCard(SET) end,tp,LOCATION_MZONE,0,1,nil) end
function s.sptg(e,tp,eg,ep,ev,re,r,rp,chk) local c=e:GetHandler(); if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and c:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP_DEFENSE) end; Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,c,1,0,0) end
function s.spop(e,tp) local c=e:GetHandler(); if c:IsRelateToEffect(e) then Duel.SpecialSummon(c,0,tp,tp,false,false,POS_FACEUP_DEFENSE) end end
