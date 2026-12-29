-- Reborn Constellation – Ursa Minor, the Guiding Star
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.synchro(c)
  local t,o=CR.add(LOCATION_DECK,CR.st)
  CR.E(c,{desc=0,type=EFFECT_TYPE_SINGLE|EFFECT_TYPE_TRIGGER_O,code=EVENT_SPSUMMON_SUCCESS,prop=EFFECT_FLAG_DELAY,hopt=1,
    con=function(e) return e:GetHandler():IsSummonType(SUMMON_TYPE_SYNCHRO) end,tg=t,op=o})
end
