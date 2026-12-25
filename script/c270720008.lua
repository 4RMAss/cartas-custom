local s,id=GetID()
function s.initial_effect(c)

local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O) e:SetCode(EVENT_SPSUMMON_SUCCESS) e:SetCategory(CATEGORY_TOHAND+CATEGORY_SEARCH)

local f=function(c) return (c:IsSetCard(0x1e90) and c:IsType(TYPE_EQUIP)) and c:IsAbleToHand() end
e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(f,tp,LOCATION_DECK,0,1,nil) end Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_DECK) end)
e:SetOperation(function(e,tp) local g=Duel.SelectMatchingCard(tp,f,tp,LOCATION_DECK,0,1,1,nil) if #g>0 then Duel.SendtoHand(g,nil,REASON_EFFECT) Duel.ConfirmCards(1-tp,g) end end) c:RegisterEffect(e)


do local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_FIELD) e:SetCode(EFFECT_CANNOT_ACTIVATE) e:SetRange(LOCATION_MZONE) e:SetProperty(EFFECT_FLAG_PLAYER_TARGET) e:SetTargetRange(0,1) e:SetCondition(function(e) local c=e:GetHandler() local p=Duel.GetCurrentPhase() return Duel.GetAttacker()==c and (p==PHASE_BATTLE_STEP or p==PHASE_DAMAGE or p==PHASE_DAMAGE_CAL) and c:GetBattleTarget() and c:GetBattleTarget():IsAttribute(ATTRIBUTE_EARTH) end) e:SetValue(function(e,re,tp) return re:IsHasType(EFFECT_TYPE_ACTIVATE) and re:GetHandler():IsType(TYPE_TRAP) end) c:RegisterEffect(e) end
end
