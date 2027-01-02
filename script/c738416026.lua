-- Testamentum Los Reyes Magos
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	local a=R.eff(c,id,0,EFFECT_TYPE_IGNITION,nil,LOCATION_MZONE,nil,function(e,tp) return not e:GetHandler():IsLevel(4) and R.has(tp,function(tc) return tc:IsFaceup() and R.lv4(tc) end) end,nil,nil,function(e)
		local c=e:GetHandler()
		if c:IsRelateToEffect(e) and c:IsFaceup() then R.temp(c,c,EFFECT_CHANGE_LEVEL,4,RESET_EVENT+RESETS_STANDARD) end
	end)
	a:SetCountLimit(1,{id,0})
	c:RegisterEffect(a)
	local d=R.eff(c,id,1,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_TO_GRAVE,nil,CATEGORY_DRAW,function(e,tp,eg,ep,ev,re,r,rp) return e:GetHandler():IsPreviousLocation(LOCATION_OVERLAY) and (r&(REASON_COST+REASON_EFFECT))~=0 end,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsPlayerCanDraw(tp,1) end
		Duel.SetOperationInfo(0,CATEGORY_DRAW,nil,0,tp,1)
	end,function(e,tp) Duel.Draw(tp,1,REASON_EFFECT) end,EFFECT_FLAG_DELAY)
	d:SetCountLimit(1,{id,1})
	c:RegisterEffect(d)
end
s.listed_series={0x7b2}
