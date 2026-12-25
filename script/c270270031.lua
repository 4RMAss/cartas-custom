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
 local e=Effect.CreateEffect(c); e:SetCategory(CATEGORY_DESTROY+CATEGORY_DAMAGE); e:SetType(EFFECT_TYPE_ACTIVATE); e:SetCode(EVENT_FREE_CHAIN); e:SetProperty(EFFECT_FLAG_CARD_TARGET); e:SetCost(s.cost); e:SetTarget(s.tg); e:SetOperation(s.op); c:RegisterEffect(e)
end
function s.cost(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return voltage(tp)>=2 end; removev(tp,2) end
function s.filter(c) return c:IsFaceup() and c:IsDestructable() end
function s.tg(e,tp,eg,ep,ev,re,r,rp,chk,chkc) if chkc then return chkc:IsOnField() and chkc:IsControler(1-tp) and s.filter(chkc) end; if chk==0 then return Duel.IsExistingTarget(s.filter,tp,0,LOCATION_ONFIELD,1,nil) end; Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY); Duel.SelectTarget(tp,s.filter,tp,0,LOCATION_ONFIELD,1,1,nil) end
function s.op(e,tp) local tc=Duel.GetFirstTarget(); if tc and tc:IsRelateToEffect(e) then local b=tc:IsType(TYPE_MONSTER) and tc:GetCounter(P)>0; local atk=tc:GetAttack(); if Duel.Destroy(tc,REASON_EFFECT)>0 and b then Duel.Damage(1-tp,800,REASON_EFFECT) end end end
