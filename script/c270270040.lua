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
 local e=Effect.CreateEffect(c); e:SetCategory(CATEGORY_ATKCHANGE+CATEGORY_POSITION); e:SetType(EFFECT_TYPE_ACTIVATE); e:SetCode(EVENT_ATTACK_ANNOUNCE); e:SetProperty(EFFECT_FLAG_CARD_TARGET); e:SetCondition(s.con); e:SetTarget(s.tg); e:SetOperation(s.op); c:RegisterEffect(e)
end
function s.con(e,tp) local at=Duel.GetAttacker(); return at and at:IsControler(1-tp) and Duel.IsExistingMatchingCard(function(c)return c:IsFaceup() and c:IsSetCard(SET) end,tp,LOCATION_MZONE,0,1,nil) end
function s.filter(c) return c:IsFaceup() and c:IsSetCard(SET) end
function s.tg(e,tp,eg,ep,ev,re,r,rp,chk,chkc) if chkc then return chkc:IsControler(tp) and chkc:IsLocation(LOCATION_MZONE) and s.filter(chkc) end; if chk==0 then return Duel.IsExistingTarget(s.filter,tp,LOCATION_MZONE,0,1,nil) end; Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP); Duel.SelectTarget(tp,s.filter,tp,LOCATION_MZONE,0,1,1,nil) end
function s.op(e,tp) local tc=Duel.GetFirstTarget(); local at=Duel.GetAttacker(); if tc and tc:IsRelateToEffect(e) and at and at:IsRelateToBattle() then local e1=Effect.CreateEffect(e:GetHandler()); e1:SetType(EFFECT_TYPE_SINGLE); e1:SetCode(EFFECT_UPDATE_ATTACK); e1:SetValue(at:GetDefense()); e1:SetReset(RESET_EVENT|RESETS_STANDARD|RESET_PHASE|PHASE_DAMAGE); tc:RegisterEffect(e1) end; if voltage(tp)>=3 then local g=Duel.GetMatchingGroup(function(c)return c:IsFaceup() and c:IsAttackPos() and c:IsCanChangePosition() end,tp,0,LOCATION_MZONE,nil); if #g>0 and Duel.SelectYesNo(tp,aux.Stringid(id,0)) then Duel.ChangePosition(g,POS_FACEUP_DEFENSE) end end end
