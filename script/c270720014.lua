local s,id=GetID()
function s.initial_effect(c)

do local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_O)
e:SetCode(EVENT_SPSUMMON_SUCCESS)
e:SetRange(LOCATION_HAND)
e:SetProperty(EFFECT_FLAG_DELAY)
e:SetCategory(CATEGORY_SPECIAL_SUMMON)
e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and e:GetHandler():IsCanBeSpecialSummoned(e,0,tp,false,false) end Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,e:GetHandler(),1,tp,LOCATION_HAND) end)
e:SetCondition(function(e,tp,eg,ep,ev,re,r,rp) return eg:IsExists(function(c) return c:IsControler(tp) and c:IsSetCard(0x1e90) and c:IsSummonType(SUMMON_TYPE_FUSION) end,1,nil) end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) if Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and e:GetHandler():IsRelateToEffect(e) then Duel.SpecialSummon(e:GetHandler(),0,tp,tp,false,false,POS_FACEUP) end end)
c:RegisterEffect(e) end


do local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O)
e:SetCode(EVENT_SPSUMMON_SUCCESS)
e:SetProperty(EFFECT_FLAG_CARD_TARGET)
e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk,chkc) local f=function(c) return c:IsFaceup() and c:IsAttribute(ATTRIBUTE_DARK) end if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and f(chkc) end if chk==0 then return Duel.IsExistingTarget(f,tp,0,LOCATION_MZONE,1,nil) end Duel.SelectTarget(tp,f,tp,0,LOCATION_MZONE,1,1,nil) end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) local tc=Duel.GetFirstTarget() if tc and tc:IsRelateToEffect(e) then local x=Effect.CreateEffect(e:GetHandler()) x:SetType(EFFECT_TYPE_SINGLE) x:SetCode(EFFECT_DISABLE) x:SetValue(1) x:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END) tc:RegisterEffect(x) local x=Effect.CreateEffect(e:GetHandler()) x:SetType(EFFECT_TYPE_SINGLE) x:SetCode(EFFECT_DISABLE_EFFECT) x:SetValue(1) x:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END) tc:RegisterEffect(x)  end end)
c:RegisterEffect(e) end

end
