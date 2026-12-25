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
 local e1=Fusion.CreateSummonEff({handler=c,fusfilter=aux.FilterBoolFunction(Card.IsSetCard,SET),extrafil=s.fextra,extraop=s.extraop})
 c:RegisterEffect(e1)
 local e2=Effect.CreateEffect(c); e2:SetDescription(aux.Stringid(id,0)); e2:SetCategory(CATEGORY_TOHAND); e2:SetType(EFFECT_TYPE_IGNITION); e2:SetRange(LOCATION_GRAVE); e2:SetCountLimit(1,id); e2:SetCost(s.cost); e2:SetTarget(s.thtg); e2:SetOperation(s.thop); c:RegisterEffect(e2)
end
-- Con "Subestación Rayonix": hasta 1 material desde el Cementerio, desterrándolo
function s.fcheck(tp,sg,fc)
 return sg:FilterCount(Card.IsLocation,nil,LOCATION_GRAVE)<=1
end
function s.fextra(e,tp,mg)
 if Duel.IsExistingMatchingCard(aux.FaceupFilter(Card.IsCode,270270001),tp,LOCATION_ONFIELD,0,1,nil) then
  local g=Duel.GetMatchingGroup(Fusion.IsMonsterFilter(Card.IsAbleToRemove),tp,LOCATION_GRAVE,0,nil)
  if #g>0 then return g,s.fcheck end
 end
 return nil
end
function s.extraop(e,tc,tp,sg)
 local rg=sg:Filter(Card.IsLocation,nil,LOCATION_GRAVE)
 if #rg>0 then
  Duel.Remove(rg,POS_FACEUP,REASON_EFFECT+REASON_MATERIAL+REASON_FUSION)
  sg:Sub(rg)
 end
end
function s.cost(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return voltage(tp)>0 end; removev(tp,1) end
function s.thtg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return e:GetHandler():IsAbleToHand() end; Duel.SetOperationInfo(0,CATEGORY_TOHAND,e:GetHandler(),1,0,0) end
function s.thop(e,tp) local c=e:GetHandler(); if c:IsRelateToEffect(e) and Duel.SendtoHand(c,nil,REASON_EFFECT)>0 then Duel.ConfirmCards(1-tp,c); local e1=Effect.CreateEffect(c); e1:SetType(EFFECT_TYPE_SINGLE); e1:SetCode(EFFECT_CANNOT_TRIGGER); e1:SetProperty(EFFECT_FLAG_CANNOT_DISABLE); e1:SetValue(1); e1:SetReset(RESET_EVENT|RESETS_STANDARD|RESET_PHASE|PHASE_END); c:RegisterEffect(e1) end end
