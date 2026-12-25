local s,id=GetID()
function s.initial_effect(c)

local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_FIELD)
e:SetCode(EFFECT_SPSUMMON_PROC)
e:SetProperty(EFFECT_FLAG_UNCOPYABLE)
e:SetRange(LOCATION_HAND)
e:SetCondition(function(e,c) if c==nil then return true end local tp=c:GetControler() return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and (Duel.GetFieldGroupCount(tp,LOCATION_MZONE,0)==0 and Duel.GetFieldGroupCount(tp,0,LOCATION_MZONE)>0) end)

c:RegisterEffect(e)
local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_SINGLE)
e:SetCode(EFFECT_UPDATE_ATTACK)
e:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
e:SetRange(LOCATION_MZONE)
e:SetCondition(function(e) local c=e:GetHandler() local bc=c:GetBattleTarget() return Duel.GetCurrentPhase()==PHASE_DAMAGE_CAL and bc and bc:IsAttribute(ATTRIBUTE_WIND) end)
e:SetValue(600)
c:RegisterEffect(e)
local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O) e:SetCode(EVENT_SUMMON_SUCCESS) e:SetProperty(EFFECT_FLAG_DELAY) e:SetCountLimit(1,id)
e:SetCategory(CATEGORY_TOHAND+CATEGORY_SEARCH)
local f=function(c) return c:IsSetCard(0x1e90) and c:IsSpell() and not c:IsCode(id) and c:IsAbleToHand() end
e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(f,tp,LOCATION_DECK,0,1,nil) end Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_DECK) end)
e:SetOperation(function(e,tp) local g=Duel.SelectMatchingCard(tp,f,tp,LOCATION_DECK,0,1,1,nil) if #g>0 then Duel.SendtoHand(g,nil,REASON_EFFECT) Duel.ConfirmCards(1-tp,g) end end)
c:RegisterEffect(e) local x=e:Clone() x:SetCode(EVENT_SPSUMMON_SUCCESS) c:RegisterEffect(x)

end
