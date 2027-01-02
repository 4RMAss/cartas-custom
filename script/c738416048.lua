-- Testamentum Arcángel Miguel, el Guardián
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	Xyz.AddProcedure(c,aux.FilterBoolFunctionEx(Card.IsSetCard,R.SET),4,2)
	c:EnableReviveLimit()
	local p=R.eff(c,id,nil,EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS,EFFECT_DESTROY_REPLACE,LOCATION_MZONE)
 p:SetCountLimit(1)
 local function f(tc,tp) return R.isT(tc) and tc:IsControler(tp) and tc:IsLocation(LOCATION_MZONE) and tc:IsReason(REASON_EFFECT) and not tc:IsReason(REASON_REPLACE) end
 p:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
  if chk==0 then return c:GetOverlayCount()>0 and rp==1-tp and eg:IsExists(f,1,nil,tp) end
  if not Duel.SelectEffectYesNo(tp,c,96) then return false end
  Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESREPLACE)
  local tc=eg:Filter(f,nil,tp):Select(tp,1,1,nil):GetFirst()
  e:SetLabelObject(tc)
  return true
 end)
 p:SetValue(function(e,tc) return tc==e:GetLabelObject() end)
 c:RegisterEffect(p)
end
s.listed_series={0x7b2}
