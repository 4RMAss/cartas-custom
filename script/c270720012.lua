local s,id=GetID()
function s.initial_effect(c)

local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_FIELD)
e:SetCode(EFFECT_SPSUMMON_PROC)
e:SetProperty(EFFECT_FLAG_UNCOPYABLE)
e:SetRange(LOCATION_HAND)
e:SetCondition(function(e,c) if c==nil then return true end local tp=c:GetControler() return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and (Duel.IsExistingMatchingCard(aux.FaceupFilter(Card.IsAttribute,ATTRIBUTE_WATER),tp,0,LOCATION_MZONE,1,nil)) end)
e:SetProperty(EFFECT_FLAG_UNCOPYABLE+EFFECT_FLAG_SPSUM_PARAM)
e:SetTargetRange(POS_FACEUP_DEFENSE,0)
c:RegisterEffect(e)
local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O) e:SetCode(EVENT_SUMMON_SUCCESS) e:SetCategory(CATEGORY_TOHAND+CATEGORY_SEARCH)

local f=function(c) return (c:IsSetCard(0x1e90) and c:IsMonster() and c:IsLevelBelow(4)) and c:IsAbleToHand() end
e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(f,tp,LOCATION_GRAVE+LOCATION_DECK,0,1,nil) end Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_GRAVE+LOCATION_DECK) end)
e:SetOperation(function(e,tp) local g=Duel.SelectMatchingCard(tp,f,tp,LOCATION_GRAVE+LOCATION_DECK,0,1,1,nil) if #g>0 then Duel.SendtoHand(g,nil,REASON_EFFECT) Duel.ConfirmCards(1-tp,g) end end) c:RegisterEffect(e)
local x=e:Clone() x:SetCode(EVENT_SPSUMMON_SUCCESS) c:RegisterEffect(x) local y=e:Clone() y:SetCode(EVENT_FLIP_SUMMON_SUCCESS) c:RegisterEffect(y)
end
