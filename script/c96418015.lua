-- Renacer Estelar de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  local function one(x,e,tp) return CR.fu(x) and x:IsMonster() and x:IsCanBeSpecialSummoned(e,0,tp,false,false) end
  local function low(x,e,tp) return one(x,e,tp) and x:IsLevelBelow(4) end
  CR.act(c,{hopt=1,cat=CATEGORY_SPECIAL_SUMMON,
    tg=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and Duel.IsExistingMatchingCard(one,tp,LOCATION_REMOVED,0,1,nil,e,tp) end end,
    op=function(e,tp) local n=Duel.GetLocationCount(tp,LOCATION_MZONE) if n<=0 then return end
      local f,max=one,1
      if CR.stars(tp)>=3 and n>=2 and not Duel.IsPlayerAffectedByEffect(tp,CARD_BLUEEYES_SPIRIT)
        and Duel.IsExistingMatchingCard(low,tp,LOCATION_REMOVED,0,2,nil,e,tp) and Duel.SelectYesNo(tp,aux.Stringid(e:GetHandler():GetOriginalCode(),1)) then f,max=low,2 end
      Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
      local g=Duel.SelectMatchingCard(tp,f,tp,LOCATION_REMOVED,0,max,max,nil,e,tp)
      if #g>0 then Duel.SpecialSummon(g,0,tp,tp,false,false,POS_FACEUP) end end})
end
