-- Dragón Aurora de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  local t,o=CR.banish(LOCATION_DECK,CR.is) CR.onsummon(c,t,o,1,true)
  CR.E(c,{desc=1,type=EFFECT_TYPE_SINGLE,code=EFFECT_SUMMON_PROC,prop=EFFECT_FLAG_CANNOT_DISABLE|EFFECT_FLAG_UNCOPYABLE,
   con=function(e,c,minc) if c==nil then return true end local tp=c:GetControler()
   return minc==0 and c:GetLevel()>4 and Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and CR.stars(tp)>=2 end})
end
