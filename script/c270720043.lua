local s,id=GetID()
function s.initial_effect(c)

local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_F)
e:SetCode(EVENT_BATTLE_DESTROYING)
e:SetCondition(function(e) local b=e:GetHandler():GetBattleTarget() return b and b:IsAttribute(ATTRIBUTE_LIGHT) end)
e:SetOperation(function(e,tp) Duel.Recover(tp,500,REASON_EFFECT) local c=e:GetHandler() if not c:IsFaceup() then return end local x=Effect.CreateEffect(c) x:SetType(EFFECT_TYPE_SINGLE) x:SetCode(EFFECT_UPDATE_ATTACK) x:SetValue(600) x:SetReset(RESET_EVENT+RESETS_STANDARD) c:RegisterEffect(x) end)
c:RegisterEffect(e)
c:EnableReviveLimit()
Fusion.AddProcMix(c,true,true,270720017,270720015)

do local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_IGNITION)
e:SetCode(EVENT_FREE_CHAIN)
e:SetRange(LOCATION_MZONE)
e:SetCountLimit(1)
e:SetCost(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(Card.IsAbleToRemoveAsCost,tp,LOCATION_GRAVE,0,1,nil) end local g=Duel.SelectMatchingCard(tp,Card.IsAbleToRemoveAsCost,tp,LOCATION_GRAVE,0,1,1,nil) Duel.Remove(g,POS_FACEUP,REASON_COST) end)
e:SetProperty(EFFECT_FLAG_CARD_TARGET)
e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk,chkc) local f=function(c) return c:IsFaceup() end if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and f(chkc) end if chk==0 then return Duel.IsExistingTarget(f,tp,0,LOCATION_MZONE,1,nil) end Duel.SelectTarget(tp,f,tp,0,LOCATION_MZONE,1,1,nil) end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) local tc=Duel.GetFirstTarget() if tc and tc:IsRelateToEffect(e) then local x=Effect.CreateEffect(e:GetHandler()) x:SetType(EFFECT_TYPE_SINGLE) x:SetCode(EFFECT_SET_ATTACK_FINAL) x:SetValue(math.floor(tc:GetAttack()/2)) x:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END) tc:RegisterEffect(x)  end end)
c:RegisterEffect(e) end

end
