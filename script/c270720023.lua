local s,id=GetID()
function s.initial_effect(c)

aux.AddEquipProcedure(c,nil,function(c) return c:IsSetCard(0x1e90) end)
local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_EQUIP) e:SetCode(EFFECT_UPDATE_DEFENSE) e:SetValue(700) c:RegisterEffect(e)

do local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_EQUIP) e:SetCode(EFFECT_INDESTRUCTABLE_COUNT) e:SetCountLimit(1) e:SetValue(function(e,re,r,rp) return (r&REASON_BATTLE)~=0 end) c:RegisterEffect(e) end
end
