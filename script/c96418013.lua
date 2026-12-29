-- Lluvia de Fragmentos de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  local function add(c) return CR.tuner(c) and c:IsAbleToHand() end
  local function cost(c,tp) return CR.is(c) and c:IsAbleToRemoveAsCost() and Duel.IsExistingMatchingCard(add,tp,LOCATION_DECK,0,1,c) end
  local _,o=CR.add(LOCATION_DECK,CR.tuner)
  CR.act(c,{hopt=1,op=o,
    cost=function(e,tp,eg,ep,ev,re,r,rp,chk)
      if chk==0 then return Duel.IsExistingMatchingCard(cost,tp,LOCATION_DECK|LOCATION_HAND,0,1,e:GetHandler(),tp) end
      Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_REMOVE)
      local g=Duel.SelectMatchingCard(tp,cost,tp,LOCATION_DECK|LOCATION_HAND,0,1,1,e:GetHandler(),tp)
      Duel.Remove(g,POS_FACEUP,REASON_COST) end,
    tg=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return true end end})
end
