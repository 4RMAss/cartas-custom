local s,id=GetID()
function s.initial_effect(c)

aux.AddEquipProcedure(c,nil,function(c) return c:IsSetCard(0x1e90) end)
local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_EQUIP) e:SetCode(EFFECT_UPDATE_ATTACK) e:SetValue(400) c:RegisterEffect(e)

do local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_O)
e:SetCode(EVENT_BATTLE_DESTROYING)
e:SetRange(LOCATION_SZONE)
e:SetCountLimit(1)
e:SetCondition(function(e,tp,eg,ep,ev,re,r,rp) return eg:IsContains(e:GetHandler():GetEquipTarget()) end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) Duel.Draw(tp,1,REASON_EFFECT) end)
c:RegisterEffect(e) end

end
