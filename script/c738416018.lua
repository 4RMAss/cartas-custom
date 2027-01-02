-- Testamentum Elías, el Profeta de Fuego
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	R.handproc(c,id,0,function(tp) return R.has(tp,function(tc) return tc:IsFaceup() and R.lv4(tc) end) end)
	local f=function(tc,lv) return R.fmon(tc) and tc:HasLevel() and not tc:IsLevel(lv) end
	local a=R.eff(c,id,0,EFFECT_TYPE_IGNITION,nil,LOCATION_MZONE,nil,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		local c=e:GetHandler()
		if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(tp) and f(chkc,c:GetLevel()) and chkc~=c end
		if chk==0 then return Duel.IsExistingTarget(f,tp,LOCATION_MZONE,0,1,c,c:GetLevel()) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TARGET)
		Duel.SelectTarget(tp,f,tp,LOCATION_MZONE,0,1,1,c,c:GetLevel())
	end,function(e,tp)
		local c=e:GetHandler()
		local tc=Duel.GetFirstTarget()
		if not (c:IsRelateToEffect(e) and tc:IsRelateToEffect(e) and tc:IsFaceup()) then return end
		if Duel.SelectOption(tp,aux.Stringid(id,1),aux.Stringid(id,2))==0 then
			R.temp(c,tc,EFFECT_CHANGE_LEVEL,c:GetLevel())
		else
			R.temp(c,c,EFFECT_CHANGE_LEVEL,tc:GetLevel())
		end
	end,EFFECT_FLAG_CARD_TARGET)
	a:SetCountLimit(1,{id,1})
	c:RegisterEffect(a)
end
s.listed_series={0x7b2}
