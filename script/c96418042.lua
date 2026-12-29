-- Dragón Guardián Polar de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.E(c,{desc=0,type=EFFECT_TYPE_FIELD|EFFECT_TYPE_TRIGGER_O,code=EVENT_ATTACK_ANNOUNCE,range=LOCATION_HAND,hopt=1,
    con=function(e,tp) return Duel.GetAttacker():IsControler(1-tp) end,
    tg=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and e:GetHandler():IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP_DEFENSE) end end,
    op=function(e,tp) local h=e:GetHandler() if h:IsRelateToEffect(e) then Duel.SpecialSummon(h,0,tp,tp,false,false,POS_FACEUP_DEFENSE) end end})
  CR.E(c,{type=EFFECT_TYPE_FIELD,code=EFFECT_CANNOT_SELECT_BATTLE_TARGET,range=LOCATION_MZONE,trange={0,LOCATION_MZONE},
   val=function(e,c) return c~=e:GetHandler() and CR.fu(c) end})
end
