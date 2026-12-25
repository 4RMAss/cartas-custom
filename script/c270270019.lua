-- Dr. Misil Voltaico Rayonix | ES019
local s,id=GetID(); local V=0x1A1
local function rv(tp) local g=Duel.GetMatchingGroup(function(c)return c:IsFaceup() and (c:IsCode(270270001,270270007,270270034)) and c:GetCounter(V)>0 end,tp,LOCATION_FZONE+LOCATION_SZONE,0,nil); if #g==0 then return false end; return g:Select(tp,1,1,nil):GetFirst():RemoveCounter(tp,V,1,REASON_COST) end
function s.initial_effect(c)
 local e1=Effect.CreateEffect(c); e1:SetCategory(CATEGORY_TOGRAVE+CATEGORY_TOHAND+CATEGORY_SEARCH); e1:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O); e1:SetCode(EVENT_SUMMON_SUCCESS); e1:SetProperty(EFFECT_FLAG_DELAY); e1:SetCountLimit(1,id); e1:SetTarget(s.mltg); e1:SetOperation(s.mlop); c:RegisterEffect(e1)
 local e2=Effect.CreateEffect(c); e2:SetCategory(CATEGORY_DESTROY+CATEGORY_DAMAGE); e2:SetType(EFFECT_TYPE_IGNITION); e2:SetProperty(EFFECT_FLAG_CARD_TARGET); e2:SetRange(LOCATION_MZONE); e2:SetCountLimit(1,{id,1}); e2:SetTarget(s.destg); e2:SetOperation(s.desop); c:RegisterEffect(e2)
end
local function hassub(tp) return Duel.IsExistingMatchingCard(function(c) return c:IsFaceup() and c:IsCode(270270001) end,tp,LOCATION_ONFIELD,0,1,nil) end
function s.mlf(c,sub) if not c:IsSetCard(0x7F01) then return false end; if sub then return c:IsAbleToHand() end; return c:IsAbleToGrave() end
function s.mltg(e,tp,eg,ep,ev,re,r,rp,chk)
 local sub=hassub(tp)
 if chk==0 then return Duel.IsExistingMatchingCard(s.mlf,tp,LOCATION_DECK,0,1,nil,sub) end
 Duel.SetOperationInfo(0,sub and CATEGORY_TOHAND or CATEGORY_TOGRAVE,nil,1,tp,LOCATION_DECK)
end
function s.mlop(e,tp)
 local sub=hassub(tp)
 Duel.Hint(HINT_SELECTMSG,tp,sub and HINTMSG_ATOHAND or HINTMSG_TOGRAVE)
 local g=Duel.SelectMatchingCard(tp,s.mlf,tp,LOCATION_DECK,0,1,1,nil,sub)
 if #g==0 then return end
 if sub then Duel.SendtoHand(g,nil,REASON_EFFECT); Duel.ConfirmCards(1-tp,g)
 else Duel.SendtoGrave(g,REASON_EFFECT) end
end
function s.df(c) return c:IsFaceup() and c:GetCounter(0x1A2)>0 and c:IsDestructable() end
function s.destg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingTarget(s.df,tp,0,LOCATION_MZONE,1,nil) and Duel.GetMatchingGroupCount(function(c)return c:IsFaceup() and (c:IsCode(270270001,270270007,270270034)) and c:GetCounter(V)>0 end,tp,LOCATION_FZONE+LOCATION_SZONE,0,nil)>0 end; Duel.SelectTarget(tp,s.df,tp,0,LOCATION_MZONE,1,1,nil) end
function s.desop(e,tp) if not rv(tp) then return end; local tc=Duel.GetFirstTarget(); if tc and tc:IsRelateToEffect(e) then if Duel.Destroy(tc,REASON_EFFECT)>0 then Duel.Damage(1-tp,500,REASON_EFFECT) end end end
