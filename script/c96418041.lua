-- Dragón Crepúsculo de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.synban(c)
  local function m(x) return x:IsAbleToHand() end
  CR.onremove(c,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(m,tp,0,LOCATION_MZONE,1,nil) end end,
    function(e,tp) Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_RTOHAND)
      Duel.SendtoHand(Duel.SelectMatchingCard(tp,m,tp,0,LOCATION_MZONE,1,1,nil),nil,REASON_EFFECT) end,1)
  local t,o=CR.add(LOCATION_DECK,function(c) return CR.mon(c) and c:IsLevelBelow(3) end)
  CR.E(c,{desc=0,type=EFFECT_TYPE_SINGLE|EFFECT_TYPE_TRIGGER_O,code=EVENT_BATTLE_DESTROYED,prop=EFFECT_FLAG_DELAY,tg=t,op=o})
end
