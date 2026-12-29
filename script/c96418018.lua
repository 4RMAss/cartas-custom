-- Retorno del Firmamento de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  local t,o=CR.draw(2)
  CR.act(c,{tg=t,op=o,cost=function(e,tp,eg,ep,ev,re,r,rp,chk)
    local function f(x) return CR.is(x) and x:IsAbleToDeckAsCost() end
    if chk==0 then return Duel.IsExistingMatchingCard(f,tp,LOCATION_GRAVE,0,2,e:GetHandler()) end
    Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TODECK)
    Duel.SendtoDeck(Duel.SelectMatchingCard(tp,f,tp,LOCATION_GRAVE,0,2,2,e:GetHandler()),nil,SEQ_DECKSHUFFLE,REASON_COST) end,hopt=1})
end
