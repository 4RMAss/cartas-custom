local s,id=GetID()
function s.initial_effect(c)

c:EnableReviveLimit()
Fusion.AddProcMix(c,true,true,270720001,270720013)

do local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_IGNITION)
e:SetCode(EVENT_FREE_CHAIN)
e:SetRange(LOCATION_MZONE)
e:SetCountLimit(1)
e:SetCategory(CATEGORY_SPECIAL_SUMMON)
e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and Duel.IsExistingMatchingCard(function(c) return c:IsSetCard(0x1e90) and c:IsMonster() and c:IsLevelBelow(4) and c:IsCanBeSpecialSummoned(e,0,tp,false,false) end,tp,LOCATION_GRAVE,0,1,nil) end Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_GRAVE) end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) local f=function(c,e,tp) return c:IsSetCard(0x1e90) and c:IsMonster() and c:IsLevelBelow(4) and c:IsCanBeSpecialSummoned(e,0,tp,false,false) end if Duel.GetLocationCount(tp,LOCATION_MZONE)>0 then local g=Duel.SelectMatchingCard(tp,f,tp,LOCATION_GRAVE,0,1,1,nil,e,tp) if #g>0 then Duel.SpecialSummon(g,0,tp,tp,false,false,POS_FACEUP) end end end)
c:RegisterEffect(e) end


do for _,code in ipairs({EFFECT_DISABLE,EFFECT_DISABLE_EFFECT}) do local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_FIELD) e:SetCode(code) e:SetRange(LOCATION_MZONE) e:SetTargetRange(0,LOCATION_MZONE) e:SetTarget(function(e,tc) local p=Duel.GetCurrentPhase() return tc==e:GetHandler():GetBattleTarget() and tc:IsAttribute(ATTRIBUTE_DARK) and (p==PHASE_DAMAGE or p==PHASE_DAMAGE_CAL) end) c:RegisterEffect(e) end end
local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_FIELD)
e:SetCode(EFFECT_UPDATE_ATTACK)
e:SetRange(LOCATION_MZONE)
e:SetTargetRange(0,LOCATION_MZONE)
e:SetTarget(function(e,tc) local p=Duel.GetCurrentPhase() return tc==e:GetHandler():GetBattleTarget() and tc:IsAttribute(ATTRIBUTE_DARK) and (p==PHASE_DAMAGE or p==PHASE_DAMAGE_CAL) end)
e:SetValue(-500)
c:RegisterEffect(e)
end
