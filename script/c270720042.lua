local s,id=GetID()
function s.initial_effect(c)

local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O)
e:SetCode(EVENT_BATTLE_DESTROYING)
e:SetCondition(function(e) local b=e:GetHandler():GetBattleTarget() return b and b:IsAttribute(ATTRIBUTE_WIND) end)
e:SetOperation(function(e,tp) Duel.Damage(1-tp,1000,REASON_EFFECT) end)
c:RegisterEffect(e)
c:EnableReviveLimit()
Fusion.AddProcMix(c,true,true,270720001,270720002)

do local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_IGNITION)
e:SetCode(EVENT_FREE_CHAIN)
e:SetRange(LOCATION_MZONE)
e:SetCountLimit(1)
e:SetCondition(function(e) return e:GetHandler():GetAttackAnnouncedCount()==0 end)
e:SetCost(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(Card.IsDiscardable,tp,LOCATION_HAND,0,1,nil) end Duel.DiscardHand(tp,Card.IsDiscardable,1,1,REASON_COST+REASON_DISCARD) end)
e:SetCategory(CATEGORY_DESTROY)
e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.GetFieldGroupCount(tp,0,LOCATION_ONFIELD)>0 end Duel.SetOperationInfo(0,CATEGORY_DESTROY,nil,1,1-tp,LOCATION_ONFIELD) end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) local g=Duel.SelectMatchingCard(tp,aux.TRUE,tp,0,LOCATION_ONFIELD,1,1,nil) Duel.Destroy(g,REASON_EFFECT) local tc=e:GetHandler() local x=Effect.CreateEffect(e:GetHandler()) x:SetType(EFFECT_TYPE_SINGLE) x:SetCode(EFFECT_CANNOT_ATTACK) x:SetValue(1) x:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END) tc:RegisterEffect(x)  end)
c:RegisterEffect(e) end

end
