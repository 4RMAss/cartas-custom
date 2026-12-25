local s,id=GetID()
function s.initial_effect(c)

c:EnableReviveLimit()
Fusion.AddProcMix(c,true,true,270720004,function(c) return c:IsSetCard(0x1e90) and not c:IsCode(270720004) end)

do local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_QUICK_O)
e:SetCode(EVENT_FREE_CHAIN)
e:SetRange(LOCATION_MZONE)
e:SetCountLimit(1)
e:SetProperty(EFFECT_FLAG_CARD_TARGET)
e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk,chkc) local f=function(c) return c:IsFaceup() end if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and f(chkc) end if chk==0 then return Duel.IsExistingTarget(f,tp,0,LOCATION_MZONE,1,nil) end Duel.SelectTarget(tp,f,tp,0,LOCATION_MZONE,1,1,nil) end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) local tc=Duel.GetFirstTarget() if tc and tc:IsRelateToEffect(e) then local x=Effect.CreateEffect(e:GetHandler()) x:SetType(EFFECT_TYPE_SINGLE) x:SetCode(EFFECT_UPDATE_ATTACK) x:SetValue(-800) x:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END) tc:RegisterEffect(x) local x=Effect.CreateEffect(e:GetHandler()) x:SetType(EFFECT_TYPE_SINGLE) x:SetCode(EFFECT_UPDATE_DEFENSE) x:SetValue(-800) x:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END) tc:RegisterEffect(x)  end end)
c:RegisterEffect(e) end


do local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_FIELD) e:SetCode(EFFECT_SET_ATTACK_FINAL) e:SetRange(LOCATION_MZONE) e:SetTargetRange(0,LOCATION_MZONE) e:SetTarget(function(e,tc) return tc==e:GetHandler():GetBattleTarget() and tc:IsAttribute(ATTRIBUTE_FIRE) and Duel.GetCurrentPhase()==PHASE_DAMAGE_CAL end) e:SetValue(function(e,c) return math.floor(c:GetAttack()/2) end) c:RegisterEffect(e) end
end
