-- Primordial Constellation – Genesis, the Origin of Creation
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.synchro(c)
  -- On Synchro Summon: banish 1 "Constellation" card from the Deck,
  -- then return 1 card the opponent controls to the hand.
  CR.E(c,{desc=0,type=EFFECT_TYPE_SINGLE|EFFECT_TYPE_TRIGGER_O,code=EVENT_SPSUMMON_SUCCESS,
    prop=EFFECT_FLAG_DELAY,
    con=function(e) return e:GetHandler():IsSummonType(SUMMON_TYPE_SYNCHRO) end,
    tg=function(e,tp,eg,ep,ev,re,r,rp,chk)
      local bf=function(c) return CR.is(c) and c:IsAbleToRemove() end
      if chk==0 then
        return Duel.IsExistingMatchingCard(bf,tp,LOCATION_DECK,0,1,nil)
          and Duel.IsExistingMatchingCard(Card.IsAbleToHand,tp,0,LOCATION_ONFIELD,1,nil)
      end
    end,
    op=function(e,tp)
      local bf=function(c) return CR.is(c) and c:IsAbleToRemove() end
      if not Duel.IsExistingMatchingCard(bf,tp,LOCATION_DECK,0,1,nil) then return end
      Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_REMOVE)
      local bg=Duel.SelectMatchingCard(tp,bf,tp,LOCATION_DECK,0,1,1,nil)
      if #bg==0 or Duel.Remove(bg,POS_FACEUP,REASON_EFFECT)==0 then return end
      if Duel.IsExistingMatchingCard(Card.IsAbleToHand,tp,0,LOCATION_ONFIELD,1,nil) then
        Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_RTOHAND)
        local g=Duel.SelectMatchingCard(tp,Card.IsAbleToHand,tp,0,LOCATION_ONFIELD,1,1,nil)
        if #g>0 then Duel.SendtoHand(g,nil,REASON_EFFECT) end
      end
    end})
  -- With 4 or more Stars (Quick Effect): return 2 Stars as cost,
  -- then shuffle 1 opponent-controlled card into the Deck.
  CR.E(c,{desc=1,type=EFFECT_TYPE_QUICK_O,code=EVENT_FREE_CHAIN,range=LOCATION_MZONE,
    con=CR.has(4),cost=CR.back(2),
    tg=function(e,tp,eg,ep,ev,re,r,rp,chk)
      if chk==0 then return Duel.IsExistingMatchingCard(Card.IsAbleToDeck,tp,0,LOCATION_ONFIELD,1,nil) end
    end,
    op=function(e,tp)
      if not Duel.IsExistingMatchingCard(Card.IsAbleToDeck,tp,0,LOCATION_ONFIELD,1,nil) then return end
      Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TODECK)
      local g=Duel.SelectMatchingCard(tp,Card.IsAbleToDeck,tp,0,LOCATION_ONFIELD,1,1,nil)
      if #g>0 then Duel.SendtoDeck(g,nil,SEQ_DECKSHUFFLE,REASON_EFFECT) end
    end})
  -- If this Synchro Summoned card is destroyed by the opponent:
  -- Special Summon a Level 4 or lower "Constellation" monster that is banished.
  local t,o=CR.summon(LOCATION_REMOVED,function(tc)
    return CR.mon(tc) and tc:IsLevelBelow(4)
  end)
  CR.E(c,{desc=2,type=EFFECT_TYPE_SINGLE|EFFECT_TYPE_TRIGGER_O,code=EVENT_DESTROYED,
    prop=EFFECT_FLAG_DELAY,
    con=function(e,tp,eg,ep,ev,re,r,rp)
      local tc=e:GetHandler()
      return tc:IsReason(REASON_DESTROY) and tc:GetReasonPlayer()==1-tp
        and tc:IsSummonType(SUMMON_TYPE_SYNCHRO)
    end,
    tg=t,op=o})
end
