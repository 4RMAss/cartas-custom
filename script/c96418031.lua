-- Dragón Galaxia de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  c:EnableReviveLimit()
  Synchro.AddProcedure(c,function(c) return CR.tuner(c) and c:IsLevel(4) end,1,1,Synchro.NonTuner(function(c) return c:IsCode(96418026) end),1,1)
  CR.E(c,{type=EFFECT_TYPE_SINGLE,code=EFFECT_SPSUMMON_COST,prop=EFFECT_FLAG_CANNOT_DISABLE|EFFECT_FLAG_UNCOPYABLE,
   cost=function(e,c,tp) return CR.stars(tp)>=5 end})
  CR.E(c,{type=EFFECT_TYPE_SINGLE,code=EFFECT_UPDATE_ATTACK,prop=EFFECT_FLAG_SINGLE_RANGE,range=LOCATION_MZONE,val=function(e) return CR.stars(e:GetHandlerPlayer())*100 end})
  local function flt(c) return c:IsAbleToRemove() end
  CR.E(c,{desc=0,type=EFFECT_TYPE_QUICK_O,code=EVENT_FREE_CHAIN,range=LOCATION_MZONE,opt=true,cost=CR.back(2),
   tg=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(flt,tp,LOCATION_ONFIELD,LOCATION_ONFIELD,1,nil) end end,
   op=function(e,tp) local g=Duel.SelectMatchingCard(tp,flt,tp,LOCATION_ONFIELD,LOCATION_ONFIELD,1,1,nil) Duel.Remove(g,POS_FACEUP,REASON_EFFECT) end})
  local t,o=CR.summon(LOCATION_GRAVE|LOCATION_REMOVED,function(c) return c:IsCode(96418026) end)
  CR.E(c,{desc=1,type=EFFECT_TYPE_SINGLE|EFFECT_TYPE_TRIGGER_O,code=EVENT_LEAVE_FIELD,prop=EFFECT_FLAG_DELAY,tg=t,op=o})
end
