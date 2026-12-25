local s,id=GetID()
function s.initial_effect(c)

local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_F)
e:SetCode(EVENT_PRE_DAMAGE_CALCULATE)

e:SetCondition(function(e) return e:GetHandler():GetBattleTarget()~=nil end)
e:SetOperation(function(e) local c=e:GetHandler() if not c:IsFaceup() then return end local x=Effect.CreateEffect(c) x:SetType(EFFECT_TYPE_SINGLE) x:SetCode(EFFECT_UPDATE_ATTACK) x:SetValue(300) x:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_BATTLE) c:RegisterEffect(x) end)
c:RegisterEffect(e)
local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_SINGLE) e:SetCode(EFFECT_INDESTRUCTABLE_BATTLE) e:SetValue(function(e,c) return c:IsAttribute(ATTRIBUTE_WATER) end) c:RegisterEffect(e)
end
