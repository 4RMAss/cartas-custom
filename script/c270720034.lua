local s,id=GetID()
function s.initial_effect(c)

do local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_ACTIVATE)
e:SetCode(EVENT_ATTACK_ANNOUNCE)
e:SetCondition(function(e,tp,eg,ep,ev,re,r,rp) local tc=Duel.GetAttackTarget() return tc and tc:IsControler(tp) and tc:IsSetCard(0x1e90) end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) local tc=Duel.GetAttackTarget() if tc then local x=Effect.CreateEffect(e:GetHandler()) x:SetType(EFFECT_TYPE_SINGLE) x:SetCode(EFFECT_UPDATE_ATTACK) x:SetValue(800) x:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END) tc:RegisterEffect(x)  end end)
c:RegisterEffect(e) end

end
