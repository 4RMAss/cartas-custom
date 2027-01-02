-- Mentora Holográfica Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local f=function(tc) return R.fmon(tc) and tc:GetLevel()>0 end
	local e=R.eff(c,id,0,EFFECT_TYPE_IGNITION,nil,LOCATION_MZONE,nil,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsControler(tp) and chkc:IsLocation(LOCATION_MZONE) and f(chkc) end
		if chk==0 then return Duel.IsExistingTarget(f,tp,LOCATION_MZONE,0,1,nil) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
		Duel.SelectTarget(tp,f,tp,LOCATION_MZONE,0,1,1,nil)
	end,function(e,tp)
		local tc=Duel.GetFirstTarget()
		if not (tc and tc:IsRelateToEffect(e) and tc:IsFaceup()) then return end
		local lv=tc:GetLevel()
		local t={1,2}
		if lv>1 then table.insert(t,-1) end
		if lv>2 then table.insert(t,-2) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_LVRANK)
		local n=Duel.AnnounceNumber(tp,table.unpack(t))
		R.temp(e:GetHandler(),tc,EFFECT_UPDATE_LEVEL,n)
	end,EFFECT_FLAG_CARD_TARGET)
	R.reg(c,e,1)
end
s.listed_series={0x7c3}
