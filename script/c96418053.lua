-- Juicio de las Estrellas de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.act(c,{code=EVENT_CHAINING,hopt=1,cost=CR.back(1),
    con=function(e,tp,eg,ep,ev) return ep~=tp and CR.stars(tp)>=2 and Duel.IsChainNegatable(ev) end,
    op=function(e,tp,eg,ep,ev,re) if Duel.NegateActivation(ev) and re:GetHandler():IsRelateToEffect(re) then Duel.Destroy(eg,REASON_EFFECT) end end})
end
