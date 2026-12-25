local s,id=GetID()
function s.initial_effect(c)

local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_F)
e:SetCode(EVENT_BATTLE_DESTROYING)
e:SetCondition(function(e) local b=e:GetHandler():GetBattleTarget() return b and b:IsAttribute(ATTRIBUTE_LIGHT) end)
e:SetOperation(function(e) local c=e:GetHandler() if not c:IsFaceup() then return end local x=Effect.CreateEffect(c) x:SetType(EFFECT_TYPE_SINGLE) x:SetCode(EFFECT_UPDATE_ATTACK) x:SetValue(500) x:SetReset(RESET_EVENT+RESETS_STANDARD) c:RegisterEffect(x) end)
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
e:SetCondition(function(e,tp,eg,ep,ev,re,r,rp) return eg:IsExists(function(c) return c:IsSetCard(0x1e90) and c:IsPreviousLocation(LOCATION_MZONE) and c:GetPreviousControler()==tp end,1,nil) end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) if Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and e:GetHandler():IsRelateToEffect(e) then Duel.SpecialSummon(e:GetHandler(),0,tp,tp,false,false,POS_FACEUP) end end)
c:RegisterEffect(e) end

end
