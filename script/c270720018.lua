local s,id=GetID()
function s.initial_effect(c)

do local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O)
e:SetCode(EVENT_SUMMON_SUCCESS)
e:SetProperty(EFFECT_FLAG_CARD_TARGET)
e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk,chkc) local f=function(c) return c:IsCanTurnSet() end if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and f(chkc) end if chk==0 then return Duel.IsExistingTarget(f,tp,0,LOCATION_MZONE,1,nil) end Duel.SelectTarget(tp,f,tp,0,LOCATION_MZONE,1,1,nil) end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) local tc=Duel.GetFirstTarget() if tc and tc:IsRelateToEffect(e) then Duel.ChangePosition(tc,POS_FACEDOWN_DEFENSE) end end)
c:RegisterEffect(e) end


do local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O)
e:SetCode(EVENT_BATTLE_DESTROYED)
e:SetCondition(function(e,tp,eg,ep,ev,re,r,rp) local b=e:GetHandler():GetReasonCard() return b and b:IsAttribute(ATTRIBUTE_LIGHT) end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) local b=e:GetHandler():GetReasonCard() if b then Duel.Recover(tp,math.max(0,b:GetBaseAttack())//2,REASON_EFFECT) end end)
c:RegisterEffect(e) end

end
