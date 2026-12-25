local s,id=GetID()
function s.initial_effect(c)

local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O) e:SetCode(EVENT_SUMMON_SUCCESS) e:SetCategory(CATEGORY_TOHAND+CATEGORY_SEARCH)

local f=function(c) return (c:IsSetCard(0x1e90) and c:IsSpell()) and c:IsAbleToHand() end
e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(f,tp,LOCATION_DECK,0,1,nil) end Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_DECK) end)
e:SetOperation(function(e,tp) local g=Duel.SelectMatchingCard(tp,f,tp,LOCATION_DECK,0,1,1,nil) if #g>0 then Duel.SendtoHand(g,nil,REASON_EFFECT) Duel.ConfirmCards(1-tp,g) end end) c:RegisterEffect(e)

local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O) e:SetCode(EVENT_BATTLE_DESTROYED) e:SetCategory(CATEGORY_DRAW) e:SetCondition(function(e) local bc=e:GetHandler():GetReasonCard() return bc and bc:IsAttribute(ATTRIBUTE_WATER) end) e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsPlayerCanDraw(tp,1) end Duel.SetOperationInfo(0,CATEGORY_DRAW,nil,0,tp,1) end) e:SetOperation(function(e,tp) Duel.Draw(tp,1,REASON_EFFECT) end) c:RegisterEffect(e)
end
