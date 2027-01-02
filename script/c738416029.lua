-- Testamentum Juan el Bautista
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	local f=function(tc) return R.mon(tc) and tc:IsLevel(6,8) end
	local a=R.eff(c,id,0,EFFECT_TYPE_IGNITION,nil,LOCATION_MZONE,CATEGORY_SPECIAL_SUMMON,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return e:GetHandler():IsAbleToGraveAsCost() end
		Duel.SendtoGrave(e:GetHandler(),REASON_COST)
	end,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.GetMZoneCount(tp,e:GetHandler())>0 and Duel.IsExistingMatchingCard(function(tc) return f(tc) and tc:IsCanBeSpecialSummoned(e,0,tp,false,false) end,tp,LOCATION_HAND,0,1,nil) end
		Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_HAND)
	end,R.spop(f,LOCATION_HAND))
	a:SetCountLimit(1,{id,0})
	c:RegisterEffect(a)
	local g=function(tc) return R.mon(tc) and tc:IsLevel(8) end
	local b=R.eff(c,id,1,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_TO_GRAVE,nil,CATEGORY_TOHAND,nil,nil,R.thtg(g,LOCATION_GRAVE),R.thop(g,LOCATION_GRAVE),EFFECT_FLAG_DELAY)
	b:SetCountLimit(1,{id,1})
	c:RegisterEffect(b)
end
s.listed_series={0x7b2}
