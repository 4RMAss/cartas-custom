local s,id=GetID()
function s.initial_effect(c)

local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_ACTIVATE) e:SetCode(EVENT_FREE_CHAIN) e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(function(c) return c:IsFaceup() and c:IsSetCard(0x1e90) end,tp,LOCATION_MZONE,0,1,nil) end end) e:SetOperation(function(e,tp) local f=function(c) return c:IsFaceup() and c:IsSetCard(0x1e90) end local g=Duel.GetMatchingGroup(f,tp,LOCATION_MZONE,0,nil) for tc in aux.Next(g) do local x=Effect.CreateEffect(e:GetHandler()) x:SetType(EFFECT_TYPE_SINGLE) x:SetCode(EFFECT_UPDATE_ATTACK) x:SetValue(300) x:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END) tc:RegisterEffect(x) local y=x:Clone() y:SetCode(EFFECT_UPDATE_DEFENSE) tc:RegisterEffect(y) end end) c:RegisterEffect(e)
end
