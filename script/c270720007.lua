local s,id=GetID()
function s.initial_effect(c)

local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O) e:SetCode(EVENT_SUMMON_SUCCESS) e:SetCategory(CATEGORY_TOHAND+CATEGORY_SEARCH)

local f=function(c) return (c:IsCode(270720001)) and c:IsAbleToHand() end
e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(f,tp,LOCATION_DECK,0,1,nil) end Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_DECK) end)
e:SetOperation(function(e,tp) local g=Duel.SelectMatchingCard(tp,f,tp,LOCATION_DECK,0,1,1,nil) if #g>0 then Duel.SendtoHand(g,nil,REASON_EFFECT) Duel.ConfirmCards(1-tp,g) end end) c:RegisterEffect(e)


do local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O)
e:SetCode(EVENT_BATTLE_DESTROYING)
e:SetCondition(function(e,tp,eg,ep,ev,re,r,rp) local b=e:GetHandler():GetBattleTarget() return b and b:IsAttribute(ATTRIBUTE_EARTH) end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) local tc=e:GetHandler() local x=Effect.CreateEffect(e:GetHandler()) x:SetType(EFFECT_TYPE_SINGLE) x:SetCode(EFFECT_EXTRA_ATTACK_MONSTER) x:SetValue(1) x:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_BATTLE) tc:RegisterEffect(x)  end)
c:RegisterEffect(e) end

end
