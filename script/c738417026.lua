-- Traductor Universal Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local f=function(tc) return R.fmon(tc) and tc:GetLevel()>0 end
	local e=R.eff(c,id,0,EFFECT_TYPE_IGNITION,nil,LOCATION_MZONE,nil,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		local h=e:GetHandler()
		if chkc then return chkc:IsControler(tp) and chkc:IsLocation(LOCATION_MZONE) and f(chkc) and chkc~=h end
		if chk==0 then return Duel.IsExistingTarget(f,tp,LOCATION_MZONE,0,1,h) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
		Duel.SelectTarget(tp,f,tp,LOCATION_MZONE,0,1,1,h)
	end,function(e,tp)
		local h,tc=e:GetHandler(),Duel.GetFirstTarget()
		if h:IsRelateToEffect(e) and h:IsFaceup() and tc and tc:IsRelateToEffect(e) and tc:IsFaceup() then R.temp(h,h,EFFECT_CHANGE_LEVEL,tc:GetLevel()) end
	end,EFFECT_FLAG_CARD_TARGET)
	R.reg(c,e,1)
	R.asmat(c,id,1,2,CATEGORY_DRAW,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsPlayerCanDraw(tp,1) end end,function(e,tp)
		if Duel.Draw(tp,1,REASON_EFFECT)>0 then
			Duel.ShuffleHand(tp)
			Duel.BreakEffect()
			Duel.DiscardHand(tp,nil,1,1,REASON_EFFECT+REASON_DISCARD)
		end
	end)
end
s.listed_series={0x7c3}
