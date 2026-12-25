-- Chamán Tótem Rayonix | ES020
local s,id=GetID()
function s.initial_effect(c)
 local e1=Effect.CreateEffect(c); e1:SetType(EFFECT_TYPE_FIELD); e1:SetCode(EFFECT_SPSUMMON_PROC); e1:SetProperty(EFFECT_FLAG_UNCOPYABLE); e1:SetRange(LOCATION_HAND); e1:SetCondition(s.spcon); c:RegisterEffect(e1)
 local e2=Effect.CreateEffect(c); e2:SetType(EFFECT_TYPE_IGNITION); e2:SetRange(LOCATION_MZONE); e2:SetCountLimit(1,id); e2:SetTarget(s.ptg); e2:SetOperation(s.pop); c:RegisterEffect(e2)
 local e3=Effect.CreateEffect(c); e3:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O); e3:SetCode(EVENT_CHANGE_POS); e3:SetProperty(EFFECT_FLAG_DELAY); e3:SetCountLimit(1,{id,1}); e3:SetCondition(s.vcon); e3:SetOperation(s.vop); c:RegisterEffect(e3)
end
function s.spcon(e,c) if c==nil then return true end; return Duel.IsExistingMatchingCard(function(x)return x:IsFaceup() and x:IsSetCard(0x7F01) and x:IsLevelBelow(4) end,c:GetControler(),LOCATION_MZONE,0,1,nil) end
function s.pf(c) return c:IsFaceup() and c:IsCanChangePosition() end
function s.ptg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingTarget(s.pf,tp,LOCATION_MZONE,0,1,nil) end; Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_POSCHANGE); Duel.SelectTarget(tp,s.pf,tp,LOCATION_MZONE,0,1,1,nil) end
function s.pop(e,tp) local tc=Duel.GetFirstTarget(); if tc and tc:IsRelateToEffect(e) and tc:IsFaceup() and tc:IsCanChangePosition() then local pos=tc:IsPosition(POS_FACEUP_ATTACK) and POS_FACEUP_DEFENSE or POS_FACEUP_ATTACK; Duel.ChangePosition(tc,pos) end end
function s.vcon(e,tp) return e:GetHandler():IsPosition(POS_FACEUP_DEFENSE) end
function s.vop(e,tp) local sc=Duel.GetFieldCard(tp,LOCATION_FZONE,0); if sc and sc:IsFaceup() and sc:IsCode(270270001) and sc:GetCounter(0x1A1)<5 then sc:AddCounter(0x1A1,1); return end; local g=Duel.GetMatchingGroup(function(c)return c:IsFaceup() and c:IsCode(270270007) end,tp,LOCATION_SZONE,0,nil); local tc=g:GetFirst(); if tc and tc:GetCounter(0x1A1)<3 then tc:AddCounter(0x1A1,1) end end
