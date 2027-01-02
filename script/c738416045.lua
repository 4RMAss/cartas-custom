-- Testamentum Josué, Capitán de Israel
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	Xyz.AddProcedure(c,aux.FilterBoolFunctionEx(Card.IsSetCard,R.SET),4,3)
	c:EnableReviveLimit()
	local a=R.eff(c,id,0,EFFECT_TYPE_IGNITION,nil,LOCATION_MZONE,nil,function() return Duel.IsAbleToEnterBP() end,R.detach(1),nil,function(e)
		local c=e:GetHandler()
		if c:IsRelateToEffect(e) and c:IsFaceup() then R.temp(c,c,EFFECT_EXTRA_ATTACK_MONSTER,1) end
	end)
	a:SetCountLimit(1)
	c:RegisterEffect(a)
end
s.listed_series={0x7b2}
