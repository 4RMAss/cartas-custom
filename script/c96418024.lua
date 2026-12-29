-- Dragón Orión de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.synchro(c)
  CR.E(c,{type=EFFECT_TYPE_SINGLE,code=EFFECT_ATTACK_ALL,val=function(e,c) return c:IsDefensePos() end})
  CR.E(c,{type=EFFECT_TYPE_SINGLE,code=EFFECT_PIERCE})
  CR.E(c,{type=EFFECT_TYPE_SINGLE,code=EFFECT_BATTLE_DESTROY_REDIRECT,con=CR.has(3),val=LOCATION_REMOVED})
  local function st(x) return x:IsSpellTrap() end
  CR.E(c,{desc=0,type=EFFECT_TYPE_SINGLE|EFFECT_TYPE_TRIGGER_O,code=EVENT_SPSUMMON_SUCCESS,prop=EFFECT_FLAG_DELAY,hopt=1,
    con=function(e) return e:GetHandler():IsSummonType(SUMMON_TYPE_SYNCHRO) end,
    tg=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(st,tp,0,LOCATION_ONFIELD,1,nil) end end,
    op=function(e,tp) Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY) Duel.Destroy(Duel.SelectMatchingCard(tp,st,tp,0,LOCATION_ONFIELD,1,1,nil),REASON_EFFECT) end})
end
