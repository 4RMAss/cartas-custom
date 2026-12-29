-- Observatorio de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  local low=function(c) return CR.mon(c) and c:IsLevelBelow(4) end
  local _,o=CR.add(LOCATION_DECK,low)
  CR.act(c,{hopt=1,op=function(e,tp) if not e:GetHandler():IsRelateToEffect(e) then return end
   if Duel.IsExistingMatchingCard(low,tp,LOCATION_DECK,0,1,nil) and Duel.SelectYesNo(tp,aux.Stringid(e:GetHandler():GetOriginalCode(),0)) then o(e,tp) end end})
  for _,code in ipairs({EFFECT_UPDATE_ATTACK,EFFECT_UPDATE_DEFENSE}) do
   CR.E(c,{type=EFFECT_TYPE_FIELD,code=code,range=LOCATION_FZONE,trange={LOCATION_MZONE,0},val=function(e) return CR.stars(e:GetHandlerPlayer())*100 end}):SetTarget(function(e,c) return CR.is(c) end)
  end
end
