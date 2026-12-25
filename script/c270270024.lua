local s,id=GetID()
local SET=0x7F01
local V=0x1A1
local function voltage(tp)
 local n=0
 local g=Duel.GetMatchingGroup(function(c) return c:IsFaceup() and (c:IsCode(270270001,270270007,270270034)) end,tp,LOCATION_ONFIELD,0,nil)
 for tc in aux.Next(g) do n=n+tc:GetCounter(V) end
 return n
end
local function addv(tp,n)
 local g=Duel.GetMatchingGroup(function(c) return c:IsFaceup() and c:IsCode(270270001,270270007,270270034) end,tp,LOCATION_ONFIELD,0,nil)
 for tc in aux.Next(g) do local mx=tc:IsCode(270270001) and 5 or 3; local k=math.min(n,mx-tc:GetCounter(V)); if k>0 then tc:AddCounter(V,k); return k end end
 return 0
end
function s.initial_effect(c)
 local e=Effect.CreateEffect(c); e:SetCategory(CATEGORY_TOHAND+CATEGORY_SEARCH+CATEGORY_COUNTER); e:SetType(EFFECT_TYPE_ACTIVATE); e:SetCode(EVENT_FREE_CHAIN); e:SetCountLimit(1,id); e:SetTarget(s.tg); e:SetOperation(s.op); c:RegisterEffect(e)
end
function s.filter(c) return c:IsSetCard(SET) and c:IsMonster() and c:IsLevelBelow(4) and c:IsAbleToHand() end
function s.tg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(s.filter,tp,LOCATION_DECK,0,1,nil) end; Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_DECK) end
function s.op(e,tp) Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND); local g=Duel.SelectMatchingCard(tp,s.filter,tp,LOCATION_DECK,0,1,1,nil); if #g>0 then Duel.SendtoHand(g,nil,REASON_EFFECT); Duel.ConfirmCards(1-tp,g) end; if Duel.IsExistingMatchingCard(function(c)return c:IsFaceup() and c:IsCode(270270001) end,tp,LOCATION_FZONE,0,1,nil) then addv(tp,1) end end
