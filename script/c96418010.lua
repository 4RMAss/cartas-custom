-- Dragón Cenit de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.synban(c)
  CR.E(c,{desc=1,type=EFFECT_TYPE_SINGLE,code=EFFECT_SUMMON_PROC,prop=EFFECT_FLAG_CANNOT_DISABLE|EFFECT_FLAG_UNCOPYABLE,
    con=function(e,c,minc) if c==nil then return true end local tp=c:GetControler()
      return minc==0 and c:GetLevel()>4 and Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and CR.stars(tp)>=2 end})
  local t,o=CR.destroyst() CR.onsummon(c,t,o,2,true)
  CR.onremove(c,nil,function(e,tp) Duel.Recover(tp,500,REASON_EFFECT) end,1)
end
