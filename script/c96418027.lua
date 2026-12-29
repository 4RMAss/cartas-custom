-- Dragón Meridiano de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.synchro(c)
  CR.E(c,{desc=0,type=EFFECT_TYPE_SINGLE|EFFECT_TYPE_TRIGGER_O,code=EVENT_SPSUMMON_SUCCESS,prop=EFFECT_FLAG_DELAY,hopt=1,
    con=function(e) return e:GetHandler():IsSummonType(SUMMON_TYPE_SYNCHRO) end,
    tg=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(nil,tp,0,LOCATION_MZONE,1,nil) end end,
    op=function(e,tp) Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY) Duel.Destroy(Duel.SelectMatchingCard(tp,nil,tp,0,LOCATION_MZONE,1,1,nil),REASON_EFFECT) end})
  CR.E(c,{desc=1,type=EFFECT_TYPE_QUICK_O,code=EVENT_CHAINING,range=LOCATION_MZONE,opt=true,
    prop=EFFECT_FLAG_DAMAGE_STEP|EFFECT_FLAG_DAMAGE_CAL,cat=CATEGORY_NEGATE|CATEGORY_DESTROY,
    con=function(e,tp,eg,ep,ev) return ep~=tp and not e:GetHandler():IsStatus(STATUS_BATTLE_DESTROYED) and Duel.IsChainNegatable(ev) end,
    cost=CR.cost(LOCATION_GRAVE,CR.is),
    tg=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return true end Duel.SetOperationInfo(0,CATEGORY_NEGATE,eg,1,0,0) end,
    op=function(e,tp,eg,ep,ev,re) if Duel.NegateActivation(ev) and re:GetHandler():IsRelateToEffect(re) then Duel.Destroy(eg,REASON_EFFECT) end end})
  local t,o=CR.add(LOCATION_REMOVED,CR.mon)
  CR.E(c,{desc=0,type=EFFECT_TYPE_SINGLE|EFFECT_TYPE_TRIGGER_O,code=EVENT_DESTROYED,prop=EFFECT_FLAG_DELAY,tg=t,op=o})
  CR.E(c,{type=EFFECT_TYPE_SINGLE,code=EFFECT_DESTROY_REPLACE,range=LOCATION_MZONE,prop=EFFECT_FLAG_SINGLE_RANGE,opt=true,tg=function(e,tp,eg,ep,ev,re,r,rp,chk) local f=function(c) return CR.is(c) and c:IsAbleToRemove() end if chk==0 then return r&REASON_EFFECT~=0 and r&REASON_REPLACE==0 and CR.stars(tp)>=4 and Duel.IsExistingMatchingCard(f,tp,LOCATION_GRAVE,0,1,nil) end if not Duel.SelectEffectYesNo(tp,e:GetHandler(),96) then return false end return Duel.Remove(Duel.SelectMatchingCard(tp,f,tp,LOCATION_GRAVE,0,1,1,nil),POS_FACEUP,REASON_EFFECT|REASON_REPLACE)>0 end})
end
