local s,id=GetID()
function s.initial_effect(c)

do local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_ACTIVATE)
e:SetCode(EVENT_DESTROYED)
e:SetCondition(function(e,tp,eg,ep,ev,re,r,rp) return eg:IsExists(function(c) return c:IsSetCard(0x1e90) and c:IsMonster() and c:IsPreviousLocation(LOCATION_MZONE) and c:GetPreviousControler()==tp end,1,nil) end)
e:SetCategory(CATEGORY_SPECIAL_SUMMON)
e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and Duel.IsExistingMatchingCard(function(c) return c:IsSetCard(0x1e90) and c:IsMonster() and c:IsLevelBelow(4) and c:IsCanBeSpecialSummoned(e,0,tp,false,false) end,tp,LOCATION_DECK,0,1,nil) end Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_DECK) end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) local f=function(c,e,tp) return c:IsSetCard(0x1e90) and c:IsMonster() and c:IsLevelBelow(4) and c:IsCanBeSpecialSummoned(e,0,tp,false,false) end if Duel.GetLocationCount(tp,LOCATION_MZONE)>0 then local g=Duel.SelectMatchingCard(tp,f,tp,LOCATION_DECK,0,1,1,nil,e,tp) if #g>0 then Duel.SpecialSummon(g,0,tp,tp,false,false,POS_FACEUP) end end end)
c:RegisterEffect(e) end

end
