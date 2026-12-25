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
 c:EnableReviveLimit(); Fusion.AddProcMix(c,true,true,270270014,aux.FilterBoolFunction(function(tc)return tc:IsSetCard(SET) and tc:IsRace(RACE_THUNDER) end))
 local e=Effect.CreateEffect(c); e:SetCategory(CATEGORY_COUNTER); e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O); e:SetProperty(EFFECT_FLAG_DELAY); e:SetCode(EVENT_SPSUMMON_SUCCESS); e:SetCondition(function(e) return e:GetHandler():IsSummonType(SUMMON_TYPE_FUSION) end); e:SetTarget(s.ptg); e:SetOperation(s.pop); c:RegisterEffect(e)
 local e2=Effect.CreateEffect(c); e2:SetCategory(CATEGORY_DESTROY+CATEGORY_DAMAGE); e2:SetType(EFFECT_TYPE_IGNITION); e2:SetProperty(EFFECT_FLAG_CARD_TARGET); e2:SetRange(LOCATION_MZONE); e2:SetCountLimit(1,id); e2:SetCost(s.cost); e2:SetTarget(s.dtg); e2:SetOperation(s.dop); c:RegisterEffect(e2)
end
function s.ptg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(par,tp,0,LOCATION_MZONE,1,nil) end; Duel.SetOperationInfo(0,CATEGORY_COUNTER,nil,2,1-tp,LOCATION_MZONE) end
function s.pop(e,tp) local g=Duel.GetMatchingGroup(par,tp,0,LOCATION_MZONE,nil); for i=1,math.min(2,#g) do Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP); local sg=g:Select(tp,1,1,nil); sg:GetFirst():AddCounter(P,1); g:Sub(sg) end end
function s.cost(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return voltage(tp)>0 end; removev(tp,1) end
function s.df(c) return c:IsFaceup() and c:GetCounter(P)>0 and c:IsDestructable() end
function s.dtg(e,tp,eg,ep,ev,re,r,rp,chk,chkc) if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and s.df(chkc) end; if chk==0 then return Duel.IsExistingTarget(s.df,tp,0,LOCATION_MZONE,1,nil) end; Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY); local g=Duel.SelectTarget(tp,s.df,tp,0,LOCATION_MZONE,1,1,nil); Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,1,0,0); Duel.SetOperationInfo(0,CATEGORY_DAMAGE,nil,0,1-tp,math.floor(g:GetFirst():GetBaseAttack()/2)) end
function s.dop(e,tp) local tc=Duel.GetFirstTarget(); if tc and tc:IsRelateToEffect(e) then local a=tc:GetBaseAttack(); if Duel.Destroy(tc,REASON_EFFECT)>0 then Duel.Damage(1-tp,math.max(0,math.floor(a/2)),REASON_EFFECT) end end end
