-- Rayonix Vortice | RAYX-ES002
local s,id=GetID()
local SET=0x7F01
local SUB=270270001
local CV=0x1A1
local function add_voltage(tp,n)
 local sc=Duel.GetFieldCard(tp,LOCATION_FZONE,0)
 if sc and sc:IsFaceup() and sc:IsCode(SUB) then local k=math.min(n,5-sc:GetCounter(CV)); if k>0 then sc:AddCounter(CV,k) end; return k end
 local g=Duel.GetMatchingGroup(function(c) return c:IsFaceup() and c:IsCode(270270007) end,tp,LOCATION_SZONE,0,nil)
 local red=g:GetFirst(); if red then local k=math.min(n,3-red:GetCounter(CV)); if k>0 then red:AddCounter(CV,k) end; return k end
 return 0
end
function s.initial_effect(c)
 local e1=Effect.CreateEffect(c); e1:SetCategory(CATEGORY_TOHAND+CATEGORY_SEARCH); e1:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O); e1:SetCode(EVENT_SUMMON_SUCCESS); e1:SetProperty(EFFECT_FLAG_DELAY); e1:SetTarget(s.thtg); e1:SetOperation(s.thop); c:RegisterEffect(e1)
 local e1b=e1:Clone(); e1b:SetCode(EVENT_SPSUMMON_SUCCESS); c:RegisterEffect(e1b)
 local e2=Effect.CreateEffect(c); e2:SetType(EFFECT_TYPE_SINGLE); e2:SetCode(EFFECT_PIERCE); c:RegisterEffect(e2)
 local e3=Effect.CreateEffect(c); e3:SetCategory(CATEGORY_COUNTER); e3:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O); e3:SetCode(EVENT_BATTLE_DESTROYING); e3:SetCondition(s.vcon); e3:SetTarget(s.vtg); e3:SetOperation(s.vop); c:RegisterEffect(e3)
end
function s.thfilter(c) return c:IsSetCard(SET) and c:IsMonster() and c:IsAbleToHand() end
function s.thtg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(s.thfilter,tp,LOCATION_DECK,0,1,nil) end; Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_DECK) end
function s.thop(e,tp) Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND); local g=Duel.SelectMatchingCard(tp,s.thfilter,tp,LOCATION_DECK,0,1,1,nil); if #g>0 then Duel.SendtoHand(g,nil,REASON_EFFECT); Duel.ConfirmCards(1-tp,g) end end
function s.vcon(e,tp,eg,ep,ev,re,r,rp) return e:GetHandler():IsRelateToBattle() end
function s.vtg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>=0 end; Duel.SetOperationInfo(0,CATEGORY_COUNTER,nil,1,tp,LOCATION_FZONE) end
function s.vop(e,tp) local c=e:GetHandler(); if c:IsRelateToBattle() then add_voltage(tp,1); if c:IsFaceup() then Duel.ChangePosition(c,POS_FACEUP_DEFENSE) end end end
