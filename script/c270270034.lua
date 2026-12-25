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
 c:EnableCounterPermit(V)
 c:SetCounterLimit(V,3)
 local ea=Effect.CreateEffect(c); ea:SetType(EFFECT_TYPE_ACTIVATE); ea:SetCode(EVENT_FREE_CHAIN); c:RegisterEffect(ea)
 local e=Effect.CreateEffect(c); e:SetType(EFFECT_TYPE_FIELD); e:SetCode(EFFECT_INDESTRUCTABLE_EFFECT); e:SetRange(LOCATION_SZONE); e:SetTargetRange(LOCATION_MZONE,0); e:SetTarget(function(e,tc)return tc:IsFaceup() and tc:IsSetCard(SET) and tc:IsDefensePos() end); e:SetValue(function(e,re)return re:GetOwnerPlayer()~=e:GetHandlerPlayer() end); c:RegisterEffect(e)
 local e2=Effect.CreateEffect(c); e2:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS); e2:SetCode(EVENT_CHANGE_POS); e2:SetRange(LOCATION_SZONE); e2:SetCountLimit(1); e2:SetCondition(s.poscon); e2:SetOperation(s.posop); c:RegisterEffect(e2)
 local e3=Effect.CreateEffect(c); e3:SetCategory(CATEGORY_TOHAND); e3:SetType(EFFECT_TYPE_IGNITION); e3:SetRange(LOCATION_SZONE); e3:SetCost(s.thcost); e3:SetTarget(s.thtg); e3:SetOperation(s.thop); c:RegisterEffect(e3)
end
function s.poscon(e,tp,eg) return eg:IsExists(function(c)return c:IsSetCard(SET) and c:IsPreviousControler(tp) end,1,nil) and e:GetHandler():GetCounter(V)<3 end
function s.posop(e,tp) local c=e:GetHandler(); if c:GetCounter(V)<3 then c:AddCounter(V,1) end end
function s.thcost(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return e:GetHandler():IsAbleToGraveAsCost() end; Duel.SendtoGrave(e:GetHandler(),REASON_COST) end
function s.thfilter(c) return c:IsSetCard(SET) and c:IsMonster() and c:IsAbleToHand() end
function s.thtg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(s.thfilter,tp,LOCATION_GRAVE,0,1,nil) end; Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_GRAVE) end
function s.thop(e,tp) Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND); local g=Duel.SelectMatchingCard(tp,s.thfilter,tp,LOCATION_GRAVE,0,1,1,nil); if #g>0 then Duel.SendtoHand(g,nil,REASON_EFFECT); Duel.ConfirmCards(1-tp,g) end end
