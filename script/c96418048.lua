-- Rugido Constelar de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.act(c,{hopt=1,con=function(e,tp) return Duel.IsExistingMatchingCard(CR.fu,tp,LOCATION_MZONE,0,1,nil) end,cost=CR.cost(LOCATION_HAND|LOCATION_GRAVE,CR.is),
    tg=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(nil,tp,0,LOCATION_ONFIELD,1,nil) end end,
    op=function(e,tp) Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
      local g=Duel.SelectMatchingCard(tp,nil,tp,0,LOCATION_ONFIELD,1,1,nil) Duel.Destroy(g,REASON_EFFECT) end})
end
