-- Dr. Crono-Rayo Rayonix | ES021
local s,id=GetID(); local V=0x1A1; local P=0x1A2
local function vc(tp) local n=0; local g=Duel.GetMatchingGroup(function(c)return c:IsFaceup() and (c:IsCode(270270001,270270007,270270034)) end,tp,LOCATION_FZONE+LOCATION_SZONE,0,nil); for tc in aux.Next(g) do n=n+tc:GetCounter(V) end; return n end
local function rv(tp,n) local g=Duel.GetMatchingGroup(function(c)return c:IsFaceup() and (c:IsCode(270270001,270270007,270270034)) end,tp,LOCATION_FZONE+LOCATION_SZONE,0,nil); for tc in aux.Next(g) do local k=math.min(n,tc:GetCounter(V)); if k>0 then tc:RemoveCounter(tp,V,k,REASON_COST); n=n-k end; if n==0 then return true end end; return false end
function s.initial_effect(c)
 local e1=Effect.CreateEffect(c); e1:SetType(EFFECT_TYPE_FIELD); e1:SetCode(EFFECT_SPSUMMON_PROC); e1:SetProperty(EFFECT_FLAG_UNCOPYABLE); e1:SetRange(LOCATION_HAND); e1:SetCondition(function(e,sc)
  local hc=e:GetHandler()
  return hc and hc:IsLocation(LOCATION_HAND) and vc(hc:GetControler())>=2
 end)
 e1:SetOperation(function(e,tp,eg,ep,ev,re,r,rp,sc)
  local hc=e:GetHandler()
  if hc then rv(hc:GetControler(),2) end
 end); c:RegisterEffect(e1)
 local e2=Effect.CreateEffect(c); e2:SetDescription(aux.Stringid(id,0)); e2:SetCategory(CATEGORY_POSITION); e2:SetType(EFFECT_TYPE_QUICK_O); e2:SetCode(EVENT_FREE_CHAIN); e2:SetRange(LOCATION_MZONE); e2:SetProperty(EFFECT_FLAG_CARD_TARGET); e2:SetCountLimit(1,id); e2:SetTarget(s.ptg); e2:SetOperation(s.pop); c:RegisterEffect(e2)
end
function s.pf(c) return c:IsFaceup() and c:GetCounter(P)>0 and c:IsCanTurnSet() end
function s.ptg(e,tp,eg,ep,ev,re,r,rp,chk,chkc) if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and s.pf(chkc) end; if chk==0 then return Duel.IsExistingTarget(s.pf,tp,0,LOCATION_MZONE,1,nil) end; Duel.SelectTarget(tp,s.pf,tp,0,LOCATION_MZONE,1,1,nil) end
function s.pop(e,tp) local tc=Duel.GetFirstTarget(); if tc and tc:IsRelateToEffect(e) and tc:IsFaceup() then Duel.ChangePosition(tc,POS_FACEDOWN_DEFENSE) end end
