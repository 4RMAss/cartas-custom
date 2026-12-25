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
 local e=Effect.CreateEffect(c); e:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS); e:SetCode(EVENT_CHANGE_POS); e:SetRange(LOCATION_SZONE); e:SetOperation(s.damop); c:RegisterEffect(e)
 local e2=Effect.CreateEffect(c); e2:SetCategory(CATEGORY_POSITION); e2:SetType(EFFECT_TYPE_IGNITION); e2:SetRange(LOCATION_SZONE); e2:SetProperty(EFFECT_FLAG_CARD_TARGET); e2:SetDescription(aux.Stringid(id,0)); e2:SetCountLimit(1,id); e2:SetCost(s.cost); e2:SetTarget(s.ptg); e2:SetOperation(s.pop); c:RegisterEffect(e2)
 local e3=Effect.CreateEffect(c); e3:SetCategory(CATEGORY_SPECIAL_SUMMON); e3:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O); e3:SetCode(EVENT_DESTROYED); e3:SetProperty(EFFECT_FLAG_DELAY); e3:SetCondition(function(e) local c=e:GetHandler(); return c:IsPreviousLocation(LOCATION_ONFIELD) and c:IsPreviousPosition(POS_FACEUP) end); e3:SetTarget(s.sptg); e3:SetOperation(s.spop); c:RegisterEffect(e3)
end
function s.damop(e,tp,eg) if #eg>0 then Duel.Damage(1-tp,300*#eg,REASON_EFFECT) end end
function s.cost(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return voltage(tp)>0 end; removev(tp,1) end
function s.pfilter(c) return c:IsFaceup() and c:IsCanChangePosition() end
function s.ptg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingTarget(s.pfilter,tp,0,LOCATION_MZONE,1,nil) end; Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_POSCHANGE); Duel.SelectTarget(tp,s.pfilter,tp,0,LOCATION_MZONE,1,1,nil) end
function s.pop(e,tp) local tc=Duel.GetFirstTarget(); if tc and tc:IsRelateToEffect(e) then Duel.ChangePosition(tc,tc:IsAttackPos() and POS_FACEUP_DEFENSE or POS_FACEUP_ATTACK) end end
function s.spfilter(c,e,tp) return c:IsSetCard(SET) and c:IsMonster() and c:IsCanBeSpecialSummoned(e,0,tp,false,false) end
function s.sptg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and Duel.IsExistingMatchingCard(s.spfilter,tp,LOCATION_GRAVE,0,1,nil,e,tp) end; Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_GRAVE) end
function s.spop(e,tp) if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end; local g=Duel.SelectMatchingCard(tp,s.spfilter,tp,LOCATION_GRAVE,0,1,1,nil,e,tp); if #g>0 then Duel.SpecialSummon(g,0,tp,tp,false,false,POS_FACEUP) end end
