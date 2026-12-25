local s,id=GetID()
function s.initial_effect(c)

do local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_ACTIVATE)
e:SetCode(EVENT_BATTLE_DESTROYED)
e:SetCondition(function(e,tp,eg,ep,ev,re,r,rp) return eg:IsExists(function(c) return c:IsSetCard(0x1e90) and c:IsPreviousLocation(LOCATION_MZONE) and c:GetPreviousControler()==tp and c:IsReason(REASON_BATTLE) end,1,nil) end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) for tc in aux.Next(eg) do if tc:IsSetCard(0x1e90) and tc:GetPreviousControler()==tp then local b=tc:GetReasonCard() if b then Duel.Destroy(b,REASON_EFFECT) end end end end)
c:RegisterEffect(e) end

end
