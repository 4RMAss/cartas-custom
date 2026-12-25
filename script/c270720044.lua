local s,id=GetID()
function s.initial_effect(c)

c:EnableReviveLimit()
Fusion.AddProcMix(c,true,false,270720001,270720001,270720001)

do local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O)
e:SetCode(EVENT_BATTLE_DESTROYING)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) local b=e:GetHandler():GetBattleTarget() if b and b:IsLocation(LOCATION_GRAVE) then local n=math.max(0,b:GetBaseAttack())//2 Duel.Damage(1-tp,n,REASON_EFFECT) if b:IsAttribute(ATTRIBUTE_LIGHT) then Duel.Recover(tp,n,REASON_EFFECT) end end end)
c:RegisterEffect(e) end


do local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_SINGLE) e:SetCode(EFFECT_SPSUMMON_CONDITION) e:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE) e:SetValue(function(e,se,sp,st) return (st&SUMMON_TYPE_FUSION)==SUMMON_TYPE_FUSION end) c:RegisterEffect(e) end
local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_SINGLE)
e:SetCode(EFFECT_CANNOT_BE_EFFECT_TARGET)
e:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
e:SetRange(LOCATION_MZONE)
e:SetValue(aux.tgoval)
c:RegisterEffect(e)
end
