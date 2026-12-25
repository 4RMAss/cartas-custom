local s,id=GetID()
function s.initial_effect(c)

do local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_ACTIVATE)
e:SetCode(EVENT_DESTROYED)
e:SetCondition(function(e,tp,eg,ep,ev,re,r,rp) return eg:IsExists(function(c) return c:IsSetCard(0x1e90) and c:IsType(TYPE_FUSION) and c:GetPreviousControler()==tp end,1,nil) end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) for tc in aux.Next(eg) do if tc:IsSetCard(0x1e90) and tc:IsType(TYPE_FUSION) and tc:GetPreviousControler()==tp then local g=tc:GetMaterial():Filter(function(c) return c:IsLocation(LOCATION_GRAVE) and c:IsCanBeSpecialSummoned(e,0,tp,false,false) end,nil) local n=math.min(2,#g,Duel.GetLocationCount(tp,LOCATION_MZONE)) if n>0 then Duel.SpecialSummon(g:Select(tp,1,n,nil),0,tp,tp,false,false,POS_FACEUP) end break end end end)
c:RegisterEffect(e) end

end
