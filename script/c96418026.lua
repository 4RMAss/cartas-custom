-- Dragón Supernova de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  CR.synchro(c)
  CR.E(c,{type=EFFECT_TYPE_FIELD,code=EFFECT_CANNOT_ACTIVATE,prop=EFFECT_FLAG_PLAYER_TARGET,range=LOCATION_MZONE,trange={0,1},
   val=function(e,re) return re:IsHasType(EFFECT_TYPE_ACTIVATE) and re:IsActiveType(TYPE_TRAP) end,
   con=function(e) return Duel.GetAttacker()==e:GetHandler() and CR.stars(e:GetHandlerPlayer())>=1 end})
  CR.E(c,{desc=0,type=EFFECT_TYPE_IGNITION,range=LOCATION_MZONE,opt=true,con=CR.has(3),cost=CR.cost(LOCATION_GRAVE,CR.is),
   tg=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.GetFieldGroupCount(tp,0,LOCATION_HAND)>0 end end,
   op=function(e,tp) local g=Duel.GetFieldGroup(tp,0,LOCATION_HAND) if #g>0 then Duel.SendtoGrave(g:RandomSelect(tp,1),REASON_EFFECT|REASON_DISCARD) end end})
  local function flt(c) return CR.is(c) and c:IsAbleToRemove() end
  CR.E(c,{type=EFFECT_TYPE_SINGLE,code=EFFECT_DESTROY_REPLACE,prop=EFFECT_FLAG_SINGLE_RANGE,range=LOCATION_MZONE,
   tg=function(e,tp,eg,ep,ev,re,r,rp,chk) local c=e:GetHandler()
    if chk==0 then return r&REASON_EFFECT~=0 and r&REASON_REPLACE==0 and CR.stars(tp)>=5 and Duel.IsExistingMatchingCard(flt,tp,LOCATION_HAND,0,1,nil) end
    if Duel.SelectEffectYesNo(tp,c,96) then local g=Duel.SelectMatchingCard(tp,flt,tp,LOCATION_HAND,0,1,1,nil)
     Duel.Remove(g,POS_FACEUP,REASON_EFFECT|REASON_REPLACE) return true end return false end})
end
