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
 c:EnableReviveLimit(); Fusion.AddProcMix(c,true,true,270270003,aux.FilterBoolFunction(function(tc)return tc:IsSetCard(SET) and tc:IsLevelBelow(4) end))
 local e=Effect.CreateEffect(c); e:SetType(EFFECT_TYPE_SINGLE); e:SetCode(EFFECT_EXTRA_ATTACK); e:SetValue(1); c:RegisterEffect(e)
 local e2=Effect.CreateEffect(c); e2:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_O); e2:SetCode(EVENT_ATTACK_ANNOUNCE); e2:SetRange(LOCATION_MZONE); e2:SetCondition(function(e,tp) return Duel.GetAttacker()==e:GetHandler() end); e2:SetTarget(s.ptg); e2:SetOperation(s.pop); c:RegisterEffect(e2)
 local e3=Effect.CreateEffect(c); e3:SetCategory(CATEGORY_DAMAGE+CATEGORY_COUNTER); e3:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O); e3:SetCode(EVENT_BATTLE_DESTROYING); e3:SetCondition(aux.bdocon); e3:SetTarget(s.dtg); e3:SetOperation(s.dop); c:RegisterEffect(e3)
end
function s.pf(c) return c:IsFaceup() and c:IsCanChangePosition() end
function s.ptg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(s.pf,tp,0,LOCATION_MZONE,1,nil) end end
function s.pop(e,tp) local g=Duel.GetMatchingGroup(s.pf,tp,0,LOCATION_MZONE,nil); if #g>0 then Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_POSCHANGE); local sg=g:Select(tp,1,1,nil); local tc=sg:GetFirst(); if tc then Duel.ChangePosition(tc,tc:IsAttackPos() and POS_FACEUP_DEFENSE or POS_FACEUP_ATTACK) end end end
function s.dtg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return true end; Duel.SetOperationInfo(0,CATEGORY_DAMAGE,nil,0,1-tp,500) end
function s.dop(e,tp) addv(tp,1); Duel.Damage(1-tp,500,REASON_EFFECT) end
