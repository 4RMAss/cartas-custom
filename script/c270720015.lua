local s,id=GetID()
function s.initial_effect(c)

do local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_FIELD) e:SetCode(EFFECT_SPSUMMON_PROC) e:SetRange(LOCATION_HAND) e:SetCondition(function(e,c) if not c then return true end local tp=c:GetControler() return Duel.IsExistingMatchingCard(s.rel,tp,LOCATION_MZONE,0,1,nil) and Duel.GetLocationCount(tp,LOCATION_MZONE)>-1 end) e:SetOperation(function(e,tp) local g=Duel.SelectMatchingCard(tp,s.rel,tp,LOCATION_MZONE,0,1,1,nil) Duel.Release(g,REASON_COST) end) c:RegisterEffect(e) end

do local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_IGNITION)
e:SetCode(EVENT_FREE_CHAIN)
e:SetRange(LOCATION_MZONE)
e:SetCountLimit(1)
e:SetProperty(EFFECT_FLAG_CARD_TARGET)
e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk,chkc) local f=function(c) return c:IsFaceup() and c:IsAttribute(ATTRIBUTE_DARK) end if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and f(chkc) end if chk==0 then return Duel.IsExistingTarget(f,tp,0,LOCATION_MZONE,1,nil) end Duel.SelectTarget(tp,f,tp,0,LOCATION_MZONE,1,1,nil) end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) local tc=Duel.GetFirstTarget() if tc and tc:IsRelateToEffect(e) then local x=Effect.CreateEffect(e:GetHandler()) x:SetType(EFFECT_TYPE_SINGLE) x:SetCode(EFFECT_DISABLE) x:SetValue(1) x:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END) tc:RegisterEffect(x) local x=Effect.CreateEffect(e:GetHandler()) x:SetType(EFFECT_TYPE_SINGLE) x:SetCode(EFFECT_DISABLE_EFFECT) x:SetValue(1) x:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END) tc:RegisterEffect(x)  end end)
c:RegisterEffect(e) end

end

function s.rel(c) return c:IsFaceup() and c:IsSetCard(0x1e90) and c:IsAttribute(ATTRIBUTE_LIGHT) and c:IsReleasable() end
