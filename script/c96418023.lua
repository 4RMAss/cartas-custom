-- Dragón Vía Láctea de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.synchro(c)
  CR.E(c,{type=EFFECT_TYPE_SINGLE,code=EFFECT_UPDATE_ATTACK,prop=EFFECT_FLAG_SINGLE_RANGE,range=LOCATION_MZONE,val=function(e) return CR.stars(e:GetHandlerPlayer())*100 end})
  for _,code in ipairs({EFFECT_UPDATE_ATTACK,EFFECT_UPDATE_DEFENSE}) do CR.E(c,{type=EFFECT_TYPE_FIELD,code=code,range=LOCATION_MZONE,trange={LOCATION_MZONE,0},con=CR.has(3),tg=function(e,c) return CR.fu(c) end,val=function(e) return CR.stars(e:GetHandlerPlayer())*100 end}) end
end
