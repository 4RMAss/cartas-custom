-- Cantante de la Estrella Errante
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.proc(c,function(tp) return Duel.IsExistingMatchingCard(CR.fu,tp,LOCATION_MZONE,0,1,nil) end,4)
  CR.synban(c)
  local a,b=CR.add(LOCATION_DECK,function(x) return CR.is(x) and not x:IsType(TYPE_TUNER) end) CR.onsummon(c,a,b,1,true)
  local t,o=CR.summon(LOCATION_HAND,function(x) return CR.mon(x) and x:IsLevelBelow(4) end) CR.onremove(c,t,o,3)
  CR.E(c,{desc=1,type=EFFECT_TYPE_IGNITION,range=LOCATION_MZONE,opt=true,cat=CATEGORY_SPECIAL_SUMMON,tg=CR.astraltg,op=CR.astralop})
end
