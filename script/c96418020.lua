-- Dragón Cometa de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.synchro(c)
  local t,o=CR.summon(LOCATION_REMOVED,function(x) return CR.mon(x) and x:IsLevelBelow(4) end)
  CR.E(c,{desc=0,type=EFFECT_TYPE_SINGLE|EFFECT_TYPE_TRIGGER_O,code=EVENT_LEAVE_FIELD,prop=EFFECT_FLAG_DELAY,hopt=1,tg=t,op=o})
  CR.E(c,{type=EFFECT_TYPE_SINGLE,code=EFFECT_DIRECT_ATTACK})
  CR.E(c,{type=EFFECT_TYPE_SINGLE,code=EFFECT_CHANGE_BATTLE_DAMAGE,val=aux.ChangeBattleDamage(1,HALF_DAMAGE),
   con=function(e) local tp=e:GetHandlerPlayer() return Duel.GetAttackTarget()==nil and CR.stars(tp)<2 and Duel.GetFieldGroupCount(tp,0,LOCATION_MZONE)>0 end})
end
