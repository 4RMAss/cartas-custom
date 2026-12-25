local s,id=GetID()
local SET=0x7F01
local V=0x1A1
local P=0x1A2
local function voltage(tp)
 local n=0
 local g=Duel.GetMatchingGroup(function(c) return c:IsFaceup() and (c:IsCode(270270001,270270007,270270034)) end,tp,LOCATION_ONFIELD,0,nil)
 for tc in aux.Next(g) do n=n+tc:GetCounter(V) end
 return n
end
local function removev(tp,n)
 if voltage(tp)<n then return false end
 local g=Duel.GetMatchingGroup(function(c) return c:IsFaceup() and (c:IsCode(270270001,270270007,270270034)) end,tp,LOCATION_ONFIELD,0,nil)
 for tc in aux.Next(g) do local k=math.min(n,tc:GetCounter(V)); if k>0 then tc:RemoveCounter(tp,V,k,REASON_COST); n=n-k end; if n==0 then return true end end
 return false
end
local function addv(tp,n)
 local g=Duel.GetMatchingGroup(function(c) return c:IsFaceup() and c:IsCode(270270001,270270007,270270034) end,tp,LOCATION_ONFIELD,0,nil)
 for tc in aux.Next(g) do local mx=tc:IsCode(270270001) and 5 or 3; local k=math.min(n,mx-tc:GetCounter(V)); if k>0 then tc:AddCounter(V,k); return k end end
 return 0
end
local function par(c) return c:IsFaceup() and c:IsCanAddCounter(P,1) end
local function ray(c) return c:IsSetCard(SET) end
function s.initial_effect(c)
 c:EnableReviveLimit(); Fusion.AddProcMixRep(c,true,true,aux.FilterBoolFunction(function(tc) return tc:IsSetCard(SET) and tc:IsLevelAbove(6) end),2,2)
 local e=Effect.CreateEffect(c); e:SetType(EFFECT_TYPE_SINGLE); e:SetCode(EFFECT_INDESTRUCTABLE_EFFECT); e:SetProperty(EFFECT_FLAG_SINGLE_RANGE); e:SetRange(LOCATION_MZONE); e:SetValue(1); c:RegisterEffect(e)
 local e3=Effect.CreateEffect(c); e3:SetType(EFFECT_TYPE_SINGLE); e3:SetCode(EFFECT_UPDATE_ATTACK); e3:SetProperty(EFFECT_FLAG_SINGLE_RANGE); e3:SetRange(LOCATION_MZONE); e3:SetValue(s.atk); c:RegisterEffect(e3)
 local e4=Effect.CreateEffect(c); e4:SetCategory(CATEGORY_POSITION); e4:SetType(EFFECT_TYPE_QUICK_O); e4:SetCode(EVENT_FREE_CHAIN); e4:SetProperty(EFFECT_FLAG_CARD_TARGET); e4:SetRange(LOCATION_MZONE); e4:SetCountLimit(1,id); e4:SetCost(s.cost); e4:SetTarget(s.ptg); e4:SetOperation(s.pop); c:RegisterEffect(e4)
end
function s.atk(e,c) local bc=Duel.GetAttacker(); local tc=Duel.GetAttackTarget(); if bc==c and tc and tc:GetCounter(P)>0 then return 800 end; return 0 end
function s.cost(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return voltage(tp)>0 end; removev(tp,1) end
function s.pf(c) return c:IsFaceup() and c:IsCanChangePosition() end
function s.ptg(e,tp,eg,ep,ev,re,r,rp,chk,chkc) if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and s.pf(chkc) end; if chk==0 then return Duel.IsExistingTarget(s.pf,tp,0,LOCATION_MZONE,1,nil) end; Duel.SelectTarget(tp,s.pf,tp,0,LOCATION_MZONE,1,1,nil) end
function s.pop(e,tp) local tc=Duel.GetFirstTarget(); if tc and tc:IsRelateToEffect(e) then Duel.ChangePosition(tc,POS_FACEUP_DEFENSE,POS_FACEUP_DEFENSE,POS_FACEUP_ATTACK,POS_FACEUP_ATTACK) end end
