-- Testamentum El Arca de Noé
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	c:SetUniqueOnField(1,0,id)
	c:RegisterEffect(R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_FREE_CHAIN))
	local p=R.eff(c,id,nil,EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS,EFFECT_DESTROY_REPLACE,LOCATION_SZONE)
 p:SetCountLimit(1)
 local function f(tc,tp) return R.isT(tc) and not tc:IsType(TYPE_XYZ) and tc:IsControler(tp) and tc:IsLocation(LOCATION_MZONE) and tc:IsReason(REASON_EFFECT) and not tc:IsReason(REASON_REPLACE) end
 p:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
  if chk==0 then return true and eg:IsExists(f,1,nil,tp) end
  if not Duel.SelectEffectYesNo(tp,c,96) then return false end
  Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESREPLACE)
  local tc=eg:Filter(f,nil,tp):Select(tp,1,1,nil):GetFirst()
  e:SetLabelObject(tc)
  return true
 end)
 p:SetValue(function(e,tc) return tc==e:GetLabelObject() end)
 c:RegisterEffect(p)
	local f=function(tc) return R.mon(tc) and tc:IsAbleToDeck() end
	local a=R.eff(c,id,0,EFFECT_TYPE_IGNITION,nil,LOCATION_SZONE,CATEGORY_TODECK+CATEGORY_DRAW,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsPlayerCanDraw(tp,1) and Duel.IsExistingMatchingCard(f,tp,LOCATION_GRAVE,0,2,nil) end
	end,function(e,tp)
		if not e:GetHandler():IsRelateToEffect(e) then return end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TODECK)
		local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(f),tp,LOCATION_GRAVE,0,2,2,nil)
		if #g==2 and Duel.SendtoDeck(g,nil,SEQ_DECKSHUFFLE,REASON_EFFECT)>0 then Duel.BreakEffect() Duel.Draw(tp,1,REASON_EFFECT) end
	end)
	a:SetCountLimit(1)
	c:RegisterEffect(a)
	local nf=function(tc) return tc:IsCode(R.id(4)) end
	local d=R.eff(c,id,1,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_DESTROYED,nil,CATEGORY_SPECIAL_SUMMON,function(e,tp,eg,ep,ev,re,r,rp) return rp==1-tp and (r&REASON_EFFECT)~=0 end,nil,R.sptg(nf,LOCATION_DECK+LOCATION_GRAVE),R.spop(nf,LOCATION_DECK+LOCATION_GRAVE),EFFECT_FLAG_DELAY)
	c:RegisterEffect(d)
end
s.listed_series={0x7b2}
