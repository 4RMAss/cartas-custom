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
local function par(c) return c:IsFaceup() end
local function ray(c) return c:IsSetCard(SET) end
function s.initial_effect(c)
 -- Rayonix: habilita Contadores de Parálisis en monstruos boca arriba de ambos lados.
 local ep=Effect.CreateEffect(c)
 ep:SetType(EFFECT_TYPE_FIELD)
 ep:SetCode(EFFECT_COUNTER_PERMIT+P)
 ep:SetRange(LOCATION_SZONE)
 ep:SetTargetRange(LOCATION_MZONE,LOCATION_MZONE)
 ep:SetTarget(function(e,tc) return tc:IsFaceup() end)
 c:RegisterEffect(ep)
 local e=Effect.CreateEffect(c); e:SetCategory(CATEGORY_COUNTER+CATEGORY_POSITION); e:SetType(EFFECT_TYPE_ACTIVATE); e:SetCode(EVENT_FREE_CHAIN); e:SetCost(s.cost); e:SetTarget(s.tg); e:SetOperation(s.op); c:RegisterEffect(e)
end
function s.cost(e,tp,eg,ep,ev,re,r,rp,chk)
 local total=voltage(tp)
 if chk==0 then return total>0 end
 local choices={}
 for i=1,total do choices[i]=i end
 local n=Duel.AnnounceNumber(tp,table.unpack(choices))
 local before=voltage(tp)
 removev(tp,n)
 e:SetLabel(before-voltage(tp))
end
function s.tg(e,tp,eg,ep,ev,re,r,rp,chk) local n=e:GetLabel(); if chk==0 then return Duel.GetMatchingGroupCount(par,tp,0,LOCATION_MZONE,nil)>=1 end; Duel.SetOperationInfo(0,CATEGORY_COUNTER,nil,n,1-tp,LOCATION_MZONE) end
function s.op(e,tp)
 local n=e:GetLabel()
 local g=Duel.GetMatchingGroup(par,tp,0,LOCATION_MZONE,nil)
 if n<=0 or #g==0 then return end
 local ct=math.min(n,#g)
 for i=1,ct do
  Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
  local sg=g:Select(tp,1,1,nil)
  local tc=sg:GetFirst()
  if not tc then break end
  local k=(i==ct) and (n-ct+1) or 1
  -- Cambiar posicion antes de aplicar la restriccion de Paralisis.
  if tc:IsCanChangePosition() and not tc:IsType(TYPE_LINK) then
   Duel.ChangePosition(tc,POS_FACEUP_DEFENSE)
  end
  tc:EnableCounterPermit(P,LOCATION_MZONE)
  tc:AddCounter(P,k)
  g:Sub(sg)
 end
end
