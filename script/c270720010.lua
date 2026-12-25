local s,id=GetID()
function s.initial_effect(c)

local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_SINGLE)
e:SetCode(EFFECT_UPDATE_DEFENSE)
e:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
e:SetRange(LOCATION_MZONE)
e:SetCondition(function(e) local c=e:GetHandler() local bc=c:GetBattleTarget() return Duel.GetCurrentPhase()==PHASE_DAMAGE_CAL and bc and bc:IsAttribute(ATTRIBUTE_WATER) end)
e:SetValue(600)
c:RegisterEffect(e)

do local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_O)
e:SetCode(EVENT_DESTROYED)
e:SetRange(LOCATION_HAND)
e:SetProperty(EFFECT_FLAG_DELAY+EFFECT_FLAG_DAMAGE_STEP)
e:SetCategory(CATEGORY_SPECIAL_SUMMON)
e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
 if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and e:GetHandler():IsCanBeSpecialSummoned(e,0,tp,false,false) end
 Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,e:GetHandler(),1,0,0)
end)
e:SetCondition(function(e,tp,eg,ep,ev,re,r,rp) return eg:IsExists(function(c) return c:IsSetCard(0x1e90) and c:IsPreviousLocation(LOCATION_MZONE) and c:GetPreviousControler()==tp and c:IsReason(REASON_BATTLE) end,1,nil) end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) if Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and e:GetHandler():IsRelateToEffect(e) then Duel.SpecialSummon(e:GetHandler(),0,tp,tp,false,false,POS_FACEUP) end end)
c:RegisterEffect(e) end

end
