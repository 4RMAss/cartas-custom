local s,id=GetID()
function s.initial_effect(c)
c:EnableReviveLimit()
Fusion.AddProcMix(c,true,false,270270010,aux.FilterBoolFunction(Card.IsSetCard,0x1e90))
Fusion.AddContactProc(c,s.contactfil,s.contactop)
local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_SINGLE) e:SetCode(EFFECT_INDESTRUCTABLE_BATTLE) e:SetValue(1) c:RegisterEffect(e)
local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_FIELD) e:SetCode(EFFECT_INDESTRUCTABLE_BATTLE) e:SetRange(LOCATION_MZONE) e:SetTargetRange(LOCATION_MZONE,0) e:SetTarget(function(e,c) return c~=e:GetHandler() and c:IsSetCard(0x1e90) end) e:SetValue(1) c:RegisterEffect(e)
local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_FIELD) e:SetCode(EFFECT_CANNOT_SELECT_BATTLE_TARGET) e:SetRange(LOCATION_MZONE) e:SetTargetRange(LOCATION_MZONE,0) e:SetTarget(function(e,c) return c~=e:GetHandler() end) e:SetValue(1) c:RegisterEffect(e)
end
function s.contactfil(tp) return Duel.GetMatchingGroup(function(c) return c:IsFaceup() and c:IsAbleToGraveAsCost() end,tp,LOCATION_MZONE,0,nil) end
function s.contactop(g) Duel.SendtoGrave(g,REASON_COST+REASON_MATERIAL+REASON_FUSION) end
