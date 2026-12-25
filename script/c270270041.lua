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
 -- Rayonix: habilita Contadores de Parálisis en monstruos boca arriba de ambos lados.
 local ep=Effect.CreateEffect(c)
 ep:SetType(EFFECT_TYPE_FIELD)
 ep:SetCode(EFFECT_COUNTER_PERMIT+0x1A2)
 ep:SetRange(LOCATION_MZONE)
 ep:SetTargetRange(LOCATION_MZONE,LOCATION_MZONE)
 ep:SetValue(LOCATION_MZONE)
 ep:SetTarget(function(e,tc) return tc:IsFaceup() end)
 c:RegisterEffect(ep)
 c:EnableReviveLimit(); Fusion.AddProcMix(c,true,true,270270002,aux.FilterBoolFunction(Card.IsSetCard,SET),aux.FilterBoolFunction(Card.IsSetCard,SET))
 local e=Effect.CreateEffect(c); e:SetCategory(CATEGORY_DESTROY); e:SetType(EFFECT_TYPE_IGNITION); e:SetRange(LOCATION_MZONE); e:SetCountLimit(1,id); e:SetCost(s.cost); e:SetTarget(s.tg); e:SetOperation(s.op); c:RegisterEffect(e)
 local e2=Effect.CreateEffect(c); e2:SetType(EFFECT_TYPE_SINGLE); e2:SetCode(EFFECT_PIERCE); c:RegisterEffect(e2)
 local e3=Effect.CreateEffect(c); e3:SetCategory(CATEGORY_COUNTER); e3:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O); e3:SetCode(EVENT_BATTLE_DESTROYING); e3:SetCondition(aux.bdocon); e3:SetTarget(s.ptg); e3:SetOperation(s.pop); c:RegisterEffect(e3)
end
function s.cost(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return voltage(tp)>=2 end; removev(tp,2) end
function s.filter(c) return c:IsSpellTrap() and c:IsDestructable() end
function s.tg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(s.filter,tp,0,LOCATION_ONFIELD,1,nil) end; local g=Duel.GetMatchingGroup(s.filter,tp,0,LOCATION_ONFIELD,nil); Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,#g,0,0) end
function s.op(e,tp) local g=Duel.GetMatchingGroup(s.filter,tp,0,LOCATION_ONFIELD,nil); if #g>0 then Duel.Destroy(g,REASON_EFFECT) end end
function s.ptg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(par,tp,0,LOCATION_MZONE,1,nil) end; Duel.SetOperationInfo(0,CATEGORY_COUNTER,nil,1,1-tp,LOCATION_MZONE) end
function s.pop(e,tp) local g=Duel.GetMatchingGroup(par,tp,0,LOCATION_MZONE,nil); if #g>0 then Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP); local sg=g:Select(tp,1,1,nil); sg:GetFirst():AddCounter(P,1) end end
