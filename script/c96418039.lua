-- Dragón Zodiacal de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.proc(c,function(tp) return CR.stars(tp)>=3 end,2)
  local function low(x) return x:IsFaceup() and x:IsAttackBelow(2000) end
  CR.E(c,{desc=0,type=EFFECT_TYPE_SINGLE|EFFECT_TYPE_TRIGGER_O,code=EVENT_SPSUMMON_SUCCESS,prop=EFFECT_FLAG_DELAY,hopt=1,
    tg=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(low,tp,0,LOCATION_MZONE,1,nil) end end,
    op=function(e,tp) Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY) Duel.Destroy(Duel.SelectMatchingCard(tp,low,tp,0,LOCATION_MZONE,1,1,nil),REASON_EFFECT) end})
  CR.proc(c,function(tp) return Duel.GetFieldGroupCount(tp,0,LOCATION_MZONE)>Duel.GetFieldGroupCount(tp,LOCATION_MZONE,0) end)
end
