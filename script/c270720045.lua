local s,id=GetID()
function s.initial_effect(c)

c:EnableReviveLimit()
Fusion.AddProcMix(c,true,true,270720008,function(c) return c:IsSetCard(0x1e90) and c:IsAttribute(ATTRIBUTE_FIRE) end)

do local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_IGNITION)
e:SetCode(EVENT_FREE_CHAIN)
e:SetRange(LOCATION_MZONE)
e:SetCountLimit(1)
e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.GetLocationCount(tp,LOCATION_SZONE)>0 and Duel.IsExistingMatchingCard(function(c) return c:IsSetCard(0x1e90) and c:IsType(TYPE_EQUIP) end,tp,LOCATION_HAND+LOCATION_DECK+LOCATION_GRAVE,0,1,nil) end end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) local tc=e:GetHandler() if Duel.GetLocationCount(tp,LOCATION_SZONE)>0 then local g=Duel.SelectMatchingCard(tp,function(c) return c:IsSetCard(0x1e90) and c:IsType(TYPE_EQUIP) end,tp,LOCATION_HAND+LOCATION_DECK+LOCATION_GRAVE,0,1,1,nil) local ec=g:GetFirst() if ec then Duel.Equip(tp,ec,tc) end end end)
c:RegisterEffect(e) end


do local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O)
e:SetCode(EVENT_BATTLE_DESTROYING)
e:SetCondition(function(e,tp,eg,ep,ev,re,r,rp) local b=e:GetHandler():GetBattleTarget() return b and b:IsAttribute(ATTRIBUTE_EARTH) end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) local tc=e:GetHandler() local x=Effect.CreateEffect(e:GetHandler()) x:SetType(EFFECT_TYPE_SINGLE) x:SetCode(EFFECT_EXTRA_ATTACK_MONSTER) x:SetValue(1) x:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_BATTLE) tc:RegisterEffect(x)  end)
c:RegisterEffect(e) end


do local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS) e:SetCode(EFFECT_DESTROY_REPLACE) e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk) local g=e:GetHandler():GetEquipGroup() if chk==0 then return #g>0 end if not Duel.SelectEffectYesNo(tp,e:GetHandler()) then return false end return Duel.Destroy(g:Select(tp,1,1,nil),REASON_EFFECT)>0 end) c:RegisterEffect(e) end
local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_SINGLE)
e:SetCode(EFFECT_UPDATE_ATTACK)
e:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
e:SetRange(LOCATION_MZONE)
e:SetValue(function(e) return 200*e:GetHandler():GetEquipGroup():FilterCount(Card.IsType,nil,TYPE_EQUIP) end)
c:RegisterEffect(e)
end
