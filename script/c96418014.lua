-- Mapa Celeste de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  local t,o=CR.add(LOCATION_DECK,function(x) return CR.mon(x) or x:IsCode(96418012) end)
  local _,b=CR.banish(LOCATION_DECK,CR.is)
  CR.act(c,{tg=t,hopt=1,op=function(e,tp) o(e,tp)
    if Duel.IsExistingMatchingCard(function(x) return CR.is(x) and x:IsAbleToRemove() end,tp,LOCATION_DECK,0,1,nil) and Duel.SelectYesNo(tp,aux.Stringid(e:GetHandler():GetOriginalCode(),0)) then b(e,tp) end end})
end
