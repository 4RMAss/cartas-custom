-- Reborn Constellation – Aegis of the Eternal Aurora
local s,id=GetID()
Duel.LoadScript("constelacion_util.lua")
function s.initial_effect(c)
  local function fuel(x) return CR.is(x) and x:IsAbleToRemove() end
  local function saved(x,tp) return CR.fu(x) and x:IsControler(tp) and x:IsLocation(LOCATION_MZONE) and x:IsReason(REASON_EFFECT) and x:GetReasonPlayer()==1-tp and not x:IsReason(REASON_REPLACE|REASON_REDIRECT) end
  for _,code in ipairs({EFFECT_DESTROY_REPLACE,EFFECT_SEND_REPLACE}) do
    local function flt(x,tp) return saved(x,tp) and (code==EFFECT_DESTROY_REPLACE or not x:IsReason(REASON_DESTROY)) end
    CR.E(c,{type=EFFECT_TYPE_FIELD|EFFECT_TYPE_CONTINUOUS,code=code,range=LOCATION_MZONE,hopt=1,
      tg=function(e,tp,eg,ep,ev,re,r,rp,chk)
        if chk==0 then return eg:IsExists(flt,1,nil,tp) and Duel.IsExistingMatchingCard(fuel,tp,LOCATION_GRAVE,0,1,nil) end
        if not Duel.SelectEffectYesNo(tp,e:GetHandler(),96) then return false end
        Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_REMOVE)
        Duel.Remove(Duel.SelectMatchingCard(tp,fuel,tp,LOCATION_GRAVE,0,1,1,nil),POS_FACEUP,REASON_EFFECT|REASON_REPLACE)
        return true end,
      val=function(e,x) return flt(x,e:GetHandlerPlayer()) end})
  end
  CR.synchro(c)
  local t,o=CR.destroyst()
  CR.E(c,{desc=0,type=EFFECT_TYPE_IGNITION,range=LOCATION_MZONE,opt=true,cost=CR.cost(LOCATION_GRAVE,CR.is),tg=t,op=o})
end
