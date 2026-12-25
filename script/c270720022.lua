local s,id=GetID()
function s.initial_effect(c)

aux.AddEquipProcedure(c,nil,function(c) return c:IsSetCard(0x1e90) end)
local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_EQUIP) e:SetCode(EFFECT_UPDATE_ATTACK) e:SetValue(600) c:RegisterEffect(e)
end
