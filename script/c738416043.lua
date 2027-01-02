-- Testamentum Noé, Patriarca del Diluvio
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	Xyz.AddProcedure(c,aux.FilterBoolFunctionEx(Card.IsSetCard,R.SET),4,2)
	c:EnableReviveLimit()
	local a=R.eff(c,id,0,EFFECT_TYPE_IGNITION,nil,LOCATION_MZONE,CATEGORY_TOHAND,nil,R.detach(1),R.thtg(R.spell,LOCATION_DECK),R.thop(R.spell,LOCATION_DECK))
	a:SetCountLimit(1,{id,0})
	c:RegisterEffect(a)
	local b=R.eff(c,id,1,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_DESTROYED,nil,CATEGORY_SPECIAL_SUMMON,nil,nil,R.sptg(R.lv4,LOCATION_GRAVE),R.spop(R.lv4,LOCATION_GRAVE),EFFECT_FLAG_DELAY)
	b:SetCountLimit(1,{id,1})
	c:RegisterEffect(b)
end
s.listed_series={0x7b2}
