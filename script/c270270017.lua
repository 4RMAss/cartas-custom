-- Quimera Voltaica de la Selva | ES017
local s,id=GetID(); local V=0x1A1; local P=0x1A2
local function vc(tp) local n=0; local g=Duel.GetMatchingGroup(function(c)return c:IsFaceup() and (c:IsCode(270270001,270270007,270270034)) end,tp,LOCATION_FZONE+LOCATION_SZONE,0,nil); for tc in aux.Next(g) do n=n+tc:GetCounter(V) end; return n end
local function rv(tp) local g=Duel.GetMatchingGroup(function(c)return c:IsFaceup() and (c:IsCode(270270001,270270007,270270034)) and c:GetCounter(V)>0 end,tp,LOCATION_FZONE+LOCATION_SZONE,0,nil); if #g==0 then return false end; local tc=g:Select(tp,1,1,nil):GetFirst(); return tc:RemoveCounter(tp,V,1,REASON_COST) end
function s.initial_effect(c)
 local e1=Effect.CreateEffect(c); e1:SetCategory(CATEGORY_DAMAGE); e1:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O); e1:SetCode(EVENT_SUMMON_SUCCESS); e1:SetProperty(EFFECT_FLAG_DELAY); e1:SetCountLimit(1,id); e1:SetTarget(s.damtg); e1:SetOperation(s.damop); c:RegisterEffect(e1); local e1b=e1:Clone(); e1b:SetCode(EVENT_SPSUMMON_SUCCESS); c:RegisterEffect(e1b)
 -- Allow face-up monsters on either field to receive Paralysis Counters.
 local ep=Effect.CreateEffect(c)
 ep:SetType(EFFECT_TYPE_FIELD)
 ep:SetCode(EFFECT_COUNTER_PERMIT+P)
 ep:SetRange(LOCATION_MZONE)
 ep:SetTargetRange(LOCATION_MZONE,LOCATION_MZONE)
 ep:SetTarget(function(e,tc) return tc:IsFaceup() end)
 c:RegisterEffect(ep)
 local e2=Effect.CreateEffect(c); e2:SetCategory(CATEGORY_COUNTER+CATEGORY_ATKCHANGE); e2:SetType(EFFECT_TYPE_IGNITION); e2:SetProperty(EFFECT_FLAG_CARD_TARGET); e2:SetRange(LOCATION_MZONE); e2:SetCountLimit(1,{id,1}); e2:SetTarget(s.ptg); e2:SetOperation(s.pop); c:RegisterEffect(e2)
end
function s.damtg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return true end; Duel.SetOperationInfo(0,CATEGORY_DAMAGE,nil,0,1-tp,0) end
function s.damop(e,tp) local g=Duel.GetMatchingGroup(function(c)return c:IsFaceup() and c:GetCounter(P)>0 end,0,LOCATION_MZONE,LOCATION_MZONE,nil); if #g>0 then Duel.Damage(1-tp,#g*500,REASON_EFFECT) end end
function s.pf(c) return c:IsFaceup() end
function s.ptg(e,tp,eg,ep,ev,re,r,rp,chk,chkc) if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and s.pf(chkc) end; if chk==0 then return vc(tp)>0 and Duel.IsExistingTarget(s.pf,tp,0,LOCATION_MZONE,1,nil) end; Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP); Duel.SelectTarget(tp,s.pf,tp,0,LOCATION_MZONE,1,1,nil); Duel.SetOperationInfo(0,CATEGORY_COUNTER,nil,1,1-tp,LOCATION_MZONE) end
function s.pop(e,tp)
 if not rv(tp) then return end
 local tc=Duel.GetFirstTarget()
 if tc and tc:IsRelateToEffect(e) and tc:IsFaceup() then
  -- Same proven per-card permission used by Subestacion v11.
  tc:EnableCounterPermit(P,LOCATION_MZONE)
  if tc:AddCounter(P,1) then
   local c=e:GetHandler(); local e1=Effect.CreateEffect(c); e1:SetType(EFFECT_TYPE_SINGLE); e1:SetCode(EFFECT_UPDATE_ATTACK); e1:SetValue(400); e1:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END); c:RegisterEffect(e1)
  end
 end
end
