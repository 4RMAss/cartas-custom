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
 local ea=Effect.CreateEffect(c); ea:SetType(EFFECT_TYPE_ACTIVATE); ea:SetCode(EVENT_FREE_CHAIN); c:RegisterEffect(ea)
 local e=Effect.CreateEffect(c); e:SetDescription(aux.Stringid(id,0)); e:SetCategory(CATEGORY_SPECIAL_SUMMON); e:SetType(EFFECT_TYPE_IGNITION); e:SetRange(LOCATION_SZONE); e:SetCountLimit(1,id); e:SetTarget(s.sptg); e:SetOperation(s.spop); c:RegisterEffect(e)
 local e2=Effect.CreateEffect(c); e2:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS); e2:SetCode(EVENT_TO_GRAVE); e2:SetRange(LOCATION_SZONE); e2:SetCondition(s.con); e2:SetOperation(s.addop); c:RegisterEffect(e2)
end
function s.spfilter(c,e,tp) return c:IsSetCard(SET) and c:IsLevelBelow(4) and c:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP_DEFENSE) end
function s.sptg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and Duel.IsExistingMatchingCard(s.spfilter,tp,LOCATION_HAND,0,1,nil,e,tp) end; Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_HAND) end
function s.spop(e,tp) if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end; Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON); local g=Duel.SelectMatchingCard(tp,s.spfilter,tp,LOCATION_HAND,0,1,1,nil,e,tp); local tc=g:GetFirst(); if tc and Duel.SpecialSummon(tc,0,tp,tp,false,false,POS_FACEUP_DEFENSE)>0 then local e1=Effect.CreateEffect(e:GetHandler()); e1:SetType(EFFECT_TYPE_SINGLE); e1:SetCode(EFFECT_DISABLE); e1:SetReset(RESET_EVENT|RESETS_STANDARD|RESET_PHASE|PHASE_END); tc:RegisterEffect(e1); local e2=e1:Clone(); e2:SetCode(EFFECT_DISABLE_EFFECT); tc:RegisterEffect(e2) end end
function s.con(e,tp,eg,ep,ev,re,r,rp) return eg:IsExists(function(c) return c:IsSetCard(SET) and c:IsPreviousControler(tp) and c:IsPreviousLocation(LOCATION_MZONE) and c:IsReason(REASON_EFFECT) end,1,nil) end
function s.addop(e,tp) addv(tp,1) end
