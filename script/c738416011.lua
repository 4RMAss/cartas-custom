-- Testamentum Abraham, el Padre de la Fe
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	R.handproc(c,id,0,function(tp) return Duel.IsExistingMatchingCard(function(tc) return tc:IsFaceup() and tc:IsCode(R.id(1)) end,tp,LOCATION_FZONE,0,1,nil) end)
	local a=R.eff(c,id,0,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_SPSUMMON_SUCCESS,nil,CATEGORY_TOHAND,nil,nil,R.thtg(R.mon,LOCATION_GRAVE),R.thop(R.mon,LOCATION_GRAVE),EFFECT_FLAG_DELAY)
	a:SetCountLimit(1,{id,1})
	c:RegisterEffect(a)
end
s.listed_series={0x7b2}
