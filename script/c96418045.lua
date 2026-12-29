-- Ofrenda al Cielo de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  local function flt(x) return CR.is(x) and x:IsAbleToRemove() end
  CR.act(c,{hopt=1,
    cost=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(Card.IsDiscardable,tp,LOCATION_HAND,0,1,e:GetHandler()) end
      Duel.DiscardHand(tp,Card.IsDiscardable,1,1,REASON_COST|REASON_DISCARD) end,
    tg=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsPlayerCanDraw(tp,1) and Duel.IsExistingMatchingCard(flt,tp,LOCATION_DECK,0,2,nil) end end,
    op=function(e,tp) Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_REMOVE)
      local g=Duel.SelectMatchingCard(tp,flt,tp,LOCATION_DECK,0,2,2,nil)
      if #g==2 and Duel.Remove(g,POS_FACEUP,REASON_EFFECT)==2 then Duel.BreakEffect() Duel.Draw(tp,1,REASON_EFFECT) end end})
end
