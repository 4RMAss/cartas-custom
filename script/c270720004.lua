local s,id=GetID()
function s.initial_effect(c)

local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_FIELD)
e:SetCode(EFFECT_SPSUMMON_PROC)
e:SetProperty(EFFECT_FLAG_UNCOPYABLE)
e:SetRange(LOCATION_HAND)
e:SetCondition(function(e,c) if c==nil then return true end local tp=c:GetControler() return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and (Duel.IsExistingMatchingCard(function(c) return c:IsFaceup() and c:IsSetCard(0x1e90) and c:IsAttribute(ATTRIBUTE_WATER) end,tp,LOCATION_MZONE,0,1,nil)) end)

c:RegisterEffect(e)

do local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_FIELD) e:SetCode(EFFECT_UPDATE_ATTACK) e:SetRange(LOCATION_MZONE) e:SetTargetRange(0,LOCATION_MZONE) e:SetTarget(function(e,tc) return tc==e:GetHandler():GetBattleTarget() and tc:IsAttribute(ATTRIBUTE_FIRE) and Duel.GetCurrentPhase()==PHASE_DAMAGE_CAL end) e:SetValue(-600) c:RegisterEffect(e) end
end
