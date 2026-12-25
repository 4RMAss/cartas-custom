local s,id=GetID()
local SET=0x7F01
local V=0x1A1
local function addv(tp,n)
 local g=Duel.GetMatchingGroup(function(c)
  return c:IsFaceup() and (c:IsCode(270270001,270270007,270270034))
 end,tp,LOCATION_ONFIELD,0,nil)
 for tc in aux.Next(g) do
  local mx=tc:IsCode(270270001) and 5 or 3
  local k=math.min(n,mx-tc:GetCounter(V))
  while k>0 and not tc:IsCanAddCounter(V,k) do k=k-1 end
  if k>0 then tc:AddCounter(V,k); n=n-k end
  if n==0 then break end
 end
end
function s.initial_effect(c)
 local e0=Effect.CreateEffect(c)
 e0:SetType(EFFECT_TYPE_ACTIVATE)
 e0:SetCode(EVENT_DESTROYED)
 e0:SetProperty(EFFECT_FLAG_DELAY+EFFECT_FLAG_DAMAGE_STEP)
 e0:SetCondition(s.con)
 e0:SetOperation(s.op)
 c:RegisterEffect(e0)
 local mark=Effect.CreateEffect(c)
 mark:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
 mark:SetCode(EVENT_TO_GRAVE)
 mark:SetOperation(function(e) e:GetHandler():RegisterFlagEffect(id,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END,0,1) end)
 c:RegisterEffect(mark)
 local e2=Effect.CreateEffect(c); e2:SetCategory(CATEGORY_TOHAND); e2:SetType(EFFECT_TYPE_IGNITION); e2:SetRange(LOCATION_GRAVE);  e2:SetCountLimit(1,id); e2:SetCondition(s.grcon); e2:SetCost(s.grcost); e2:SetTarget(s.thtg); e2:SetOperation(s.thop); c:RegisterEffect(e2)
end
function s.con(e,tp,eg) return eg:IsExists(function(c)return c:IsSetCard(SET) and c:IsPreviousControler(tp) and c:IsReason(REASON_BATTLE+REASON_EFFECT) and c:IsPreviousLocation(LOCATION_MZONE) end,1,nil) end
function s.op(e,tp) addv(tp,2) end
function s.grcon(e,tp) return e:GetHandler():GetFlagEffect(id)==0 end
function s.grcost(e,tp,eg,ep,ev,re,r,rp,chk)
 local c=e:GetHandler()
 if chk==0 then return c:IsAbleToRemoveAsCost() end
 Duel.Remove(c,POS_FACEUP,REASON_COST)
end
function s.thfilter(c) return c:IsSetCard(SET) and c:IsType(TYPE_MONSTER) and c:IsLevel(4) and c:IsAbleToHand() end
function s.thtg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(s.thfilter,tp,LOCATION_DECK,0,1,nil) end; Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_DECK) end
function s.thop(e,tp) Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND); local g=Duel.SelectMatchingCard(tp,s.thfilter,tp,LOCATION_DECK,0,1,1,nil); if #g>0 then Duel.SendtoHand(g,nil,REASON_EFFECT); Duel.ConfirmCards(1-tp,g) end end
