-- Testamentum María, la Bendecida
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	local f=function(tc) return tc:IsCode(R.id(3)) end
	R.onsum(c,id,0,0,CATEGORY_TOHAND,R.thtg(f,LOCATION_DECK+LOCATION_GRAVE),R.thop(f,LOCATION_DECK+LOCATION_GRAVE),true)
	local rf=function(tc,tp) return R.fmon(tc) and tc:IsControler(tp) and tc:IsLocation(LOCATION_MZONE) and tc:IsReason(REASON_BATTLE) and not tc:IsReason(REASON_REPLACE) end
	local rep=R.eff(c,id,nil,EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS,EFFECT_DESTROY_REPLACE,LOCATION_GRAVE)
	rep:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return eg:IsExists(rf,1,nil,tp) and e:GetHandler():IsAbleToRemove() end
		return Duel.SelectEffectYesNo(tp,e:GetHandler(),96)
	end)
	rep:SetValue(function(e,tc) return rf(tc,e:GetHandlerPlayer()) end)
	rep:SetOperation(function(e) Duel.Remove(e:GetHandler(),POS_FACEUP,REASON_EFFECT+REASON_REPLACE) end)
	c:RegisterEffect(rep)
end
s.listed_series={0x7b2}
