-- Testamentum David, Rey de Israel
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	Xyz.AddProcedure(c,aux.FilterBoolFunctionEx(Card.IsSetCard,R.SET),4,2)
	c:EnableReviveLimit()
	c:RegisterEffect(R.eff(c,id,0,EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_O,EVENT_ATTACK_ANNOUNCE,LOCATION_MZONE,nil,nil,R.detach(1),nil,function() Duel.NegateAttack() end))
	local b=R.eff(c,id,1,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_BATTLE_DESTROYING,nil,CATEGORY_TOHAND,aux.bdocon,nil,R.thtg(R.isT,LOCATION_GRAVE),R.thop(R.isT,LOCATION_GRAVE))
	b:SetCountLimit(1,id)
	c:RegisterEffect(b)
end
s.listed_series={0x7b2}
