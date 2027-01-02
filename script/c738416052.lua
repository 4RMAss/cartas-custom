-- Testamentum Pedro, Pescador de Hombres
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	Xyz.AddProcedure(c,aux.FilterBoolFunctionEx(Card.IsSetCard,R.SET),4,2)
	c:EnableReviveLimit()
	local mf=function(tc,sc,tp) return not tc:IsType(TYPE_TOKEN) and tc:IsAbleToChangeControler() end
	local a=R.eff(c,id,0,EFFECT_TYPE_IGNITION,nil,LOCATION_MZONE,nil,nil,R.detach(2),function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and mf(chkc) end
		if chk==0 then return Duel.IsExistingTarget(mf,tp,0,LOCATION_MZONE,1,nil) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_XMATERIAL)
		Duel.SelectTarget(tp,mf,tp,0,LOCATION_MZONE,1,1,nil)
	end,function(e,tp)
		local c=e:GetHandler()
		local tc=Duel.GetFirstTarget()
		if c:IsRelateToEffect(e) and tc:IsRelateToEffect(e) and not tc:IsImmuneToEffect(e) then
			local og=tc:GetOverlayGroup()
			if #og>0 then Duel.SendtoGrave(og,REASON_RULE) end
			Duel.Overlay(c,Group.FromCards(tc))
		end
	end,EFFECT_FLAG_CARD_TARGET)
	a:SetCountLimit(1,id)
	c:RegisterEffect(a)
end
s.listed_series={0x7b2}
