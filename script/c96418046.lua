-- Santuario de las Marcas de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  local function syn(x,tp) return CR.fu(x) and x:IsType(TYPE_SYNCHRO) and x:IsControler(tp) and x:IsLocation(LOCATION_MZONE) and x:IsReason(REASON_BATTLE|REASON_EFFECT) and not x:IsReason(REASON_REPLACE) end
  local function fuel(x) return CR.is(x) and x:IsAbleToRemove() end
  CR.E(c,{type=EFFECT_TYPE_FIELD|EFFECT_TYPE_CONTINUOUS,code=EFFECT_DESTROY_REPLACE,range=LOCATION_SZONE,opt=true,
    tg=function(e,tp,eg,ep,ev,re,r,rp,chk)
      if chk==0 then return eg:IsExists(syn,1,nil,tp) and Duel.IsExistingMatchingCard(fuel,tp,LOCATION_DECK,0,1,nil) end
      return Duel.SelectEffectYesNo(tp,e:GetHandler(),96) end,
    val=function(e,x) return syn(x,e:GetHandlerPlayer()) end,
    op=function(e,tp) local g=Duel.SelectMatchingCard(tp,fuel,tp,LOCATION_DECK,0,1,1,nil) Duel.Remove(g,POS_FACEUP,REASON_EFFECT) end})
  CR.act(c,{})
  CR.E(c,{type=EFFECT_TYPE_FIELD|EFFECT_TYPE_CONTINUOUS,code=EVENT_REMOVE,range=LOCATION_SZONE,opt=true,
   con=function(e,tp,eg) return eg:IsExists(function(c) return CR.mon(c) and c:IsFaceup() and c:IsControler(tp) end,1,nil) end,
   op=function(e,tp) Duel.Hint(HINT_CARD,0,e:GetHandler():GetOriginalCode()) Duel.Recover(tp,300,REASON_EFFECT) end})
end
