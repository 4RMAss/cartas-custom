-- Cantante Velo Boreal de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.proc(c,function(tp) return Duel.IsExistingMatchingCard(CR.fu,tp,LOCATION_MZONE,0,1,nil) end,1)
  CR.synban(c)
  CR.E(c,{type=EFFECT_TYPE_SINGLE,code=EFFECT_INDESTRUCTABLE_BATTLE,prop=EFFECT_FLAG_SINGLE_RANGE,range=LOCATION_MZONE,con=CR.has(2),val=1})
end
