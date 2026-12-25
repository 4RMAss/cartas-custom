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
 local e=Effect.CreateEffect(c); e:SetCategory(CATEGORY_NEGATE+CATEGORY_DESTROY); e:SetType(EFFECT_TYPE_ACTIVATE); e:SetCode(EVENT_CHAINING); e:SetCondition(s.con); e:SetCost(s.cost); e:SetTarget(s.tg); e:SetOperation(s.op); e:SetCountLimit(1,id); c:RegisterEffect(e)
end
function s.con(e,tp,eg,ep,ev,re,r,rp) return rp==1-tp and Duel.IsChainNegatable(ev) and Duel.IsExistingMatchingCard(function(c)return c:IsFaceup() and c:IsSetCard(SET) and c:IsType(TYPE_MONSTER) end,tp,LOCATION_MZONE,0,1,nil) end
function s.cost(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return voltage(tp)>0 end; removev(tp,1) end
function s.tg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return true end; Duel.SetOperationInfo(0,CATEGORY_NEGATE,eg,1,0,0); Duel.SetOperationInfo(0,CATEGORY_DESTROY,eg,1,0,0) end
function s.op(e,tp,eg,ep,ev,re,r,rp) if Duel.NegateActivation(ev) then Duel.Destroy(eg,REASON_EFFECT) end end
