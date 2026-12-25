local s,id=GetID()
function s.initial_effect(c)

do local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_ACTIVATE)
e:SetCode(EVENT_SUMMON_SUCCESS)
e:SetCondition(function(e,tp,eg,ep,ev,re,r,rp) return eg:IsExists(Card.IsControler,1,nil,1-tp) end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) for tc in aux.Next(eg) do if tc:IsControler(1-tp) and tc:IsFaceup() then Duel.ChangePosition(tc,POS_FACEUP_DEFENSE) local x=Effect.CreateEffect(e:GetHandler()) x:SetType(EFFECT_TYPE_SINGLE) x:SetCode(EFFECT_CANNOT_CHANGE_POSITION) x:SetValue(1) x:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END+RESET_OPPO_TURN) tc:RegisterEffect(x)  end end end)
c:RegisterEffect(e) local x=e:Clone() x:SetCode(EVENT_SPSUMMON_SUCCESS) c:RegisterEffect(x) local y=e:Clone() y:SetCode(EVENT_FLIP_SUMMON_SUCCESS) c:RegisterEffect(y) end

end
