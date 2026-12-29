-- Dragón Asteroide de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.onremove(c,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and e:GetHandler():IsCanBeSpecialSummoned(e,0,tp,false,false) end end,
    function(e,tp) local h=e:GetHandler() if h:IsRelateToEffect(e) then Duel.SpecialSummon(h,0,tp,tp,false,false,POS_FACEUP) end end,1)
  CR.E(c,{type=EFFECT_TYPE_SINGLE,code=EFFECT_PIERCE})
end
