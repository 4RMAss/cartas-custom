-- Nina Ciber-Garra Rayonix | ES015
local s,id=GetID(); local V=0x1A1; local P=0x1A2
local function vc(tp) local n=0; local g=Duel.GetMatchingGroup(function(c)return c:IsFaceup() and (c:IsCode(270270001,270270007,270270034)) end,tp,LOCATION_FZONE+LOCATION_SZONE,0,nil); for tc in aux.Next(g) do n=n+tc:GetCounter(V) end; return n end
local function rv(tp) local g=Duel.GetMatchingGroup(function(c)return c:IsFaceup() and (c:IsCode(270270001,270270007,270270034)) and c:GetCounter(V)>0 end,tp,LOCATION_FZONE+LOCATION_SZONE,0,nil); if #g==0 then return false end; Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_EFFECT); local tc=g:Select(tp,1,1,nil):GetFirst(); return tc:RemoveCounter(tp,V,1,REASON_COST) end
function s.initial_effect(c)
 local e1=Effect.CreateEffect(c); e1:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O); e1:SetCode(EVENT_SUMMON_SUCCESS); e1:SetProperty(EFFECT_FLAG_DELAY); e1:SetCountLimit(1,id); e1:SetTarget(s.ptg); e1:SetOperation(s.pop); c:RegisterEffect(e1)
 local e2=e1:Clone(); e2:SetCode(EVENT_SPSUMMON_SUCCESS); c:RegisterEffect(e2)
 local e3=Effect.CreateEffect(c); e3:SetDescription(aux.Stringid(id,1)); e3:SetCategory(CATEGORY_DESTROY+CATEGORY_COUNTER); e3:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O); e3:SetCode(EVENT_ATTACK_ANNOUNCE); e3:SetCountLimit(1,{id,1}); e3:SetCondition(s.atcon); e3:SetTarget(s.attg); e3:SetOperation(s.atop); c:RegisterEffect(e3)
end
function s.pf(c) return c:IsFaceup() and c:IsCanChangePosition() end
function s.ptg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingTarget(s.pf,tp,0,LOCATION_MZONE,1,nil) end; Duel.SelectTarget(tp,s.pf,tp,0,LOCATION_MZONE,1,1,nil) end
function s.pop(e,tp) local tc=Duel.GetFirstTarget(); if tc and tc:IsRelateToEffect(e) then Duel.ChangePosition(tc,POS_FACEUP_DEFENSE) end end
function s.atcon(e,tp) local bt=e:GetHandler():GetBattleTarget(); return bt and bt:IsDefensePos() and vc(tp)>0 end
function s.attg(e,tp,eg,ep,ev,re,r,rp,chk) local bt=e:GetHandler():GetBattleTarget(); if chk==0 then return bt and bt:IsRelateToBattle() end; Duel.SetOperationInfo(0,CATEGORY_DESTROY,bt,1,0,0) end
function s.atop(e,tp)
 local c=e:GetHandler()
 local bt=c:GetBattleTarget()
 if not (bt and bt:IsRelateToBattle()) then return end
 if not rv(tp) then return end
 if Duel.Destroy(bt,REASON_EFFECT)==0 then return end
 local g=Duel.GetMatchingGroup(Card.IsFaceup,tp,0,LOCATION_MZONE,nil)
 if #g==0 then return end
 Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
 local tc=g:Select(tp,1,1,nil):GetFirst()
 if tc then
  tc:EnableCounterPermit(P)
  tc:AddCounter(P,1)
 end
end
