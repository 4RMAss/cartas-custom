local s,id=GetID()
function s.initial_effect(c)

local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_ACTIVATE) e:SetCode(EVENT_FREE_CHAIN) e:SetCategory(CATEGORY_RECOVER) e:SetOperation(function(e,tp) local n=Duel.IsExistingMatchingCard(function(c) return c:IsFaceup() and c:IsSetCard(0x1e90) and c:IsType(TYPE_FUSION) end,tp,LOCATION_MZONE,0,1,nil) and 1500 or 1000 Duel.Recover(tp,n,REASON_EFFECT) end) c:RegisterEffect(e)
end
