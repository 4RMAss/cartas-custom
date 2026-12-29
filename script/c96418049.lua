-- Cadenas Celestes de la Constelación Rota
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  for _,code in ipairs({EFFECT_DISABLE,EFFECT_DISABLE_EFFECT}) do
    CR.E(c,{type=EFFECT_TYPE_FIELD,code=code,range=LOCATION_SZONE,trange={0,LOCATION_MZONE},tg=function(e,x) return e:GetHandler():IsHasCardTarget(x) end})
  end
  CR.act(c,{prop=EFFECT_FLAG_CARD_TARGET,
   tg=function(e,tp,eg,ep,ev,re,r,rp,chk,chkc) if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) end
    if chk==0 then return Duel.IsExistingTarget(nil,tp,0,LOCATION_MZONE,1,nil) end Duel.SelectTarget(tp,nil,tp,0,LOCATION_MZONE,1,1,nil) end,
   op=function(e) local c,tc=e:GetHandler(),Duel.GetFirstTarget() if c:IsRelateToEffect(e) and tc:IsRelateToEffect(e) then c:SetCardTarget(tc) end end})
  CR.E(c,{type=EFFECT_TYPE_FIELD,code=EFFECT_CANNOT_ATTACK,range=LOCATION_SZONE,trange={0,LOCATION_MZONE},
   con=function(e) return CR.syn(e:GetHandlerPlayer()) end}):SetTarget(function(e,c) return e:GetHandler():IsHasCardTarget(c) end)
end
