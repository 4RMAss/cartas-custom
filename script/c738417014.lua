-- Dron Reparador Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local f=function(tc) return R.mon(tc) and not tc:IsCode(id) end
	R.onsum(c,id,0,1,CATEGORY_TOHAND,R.thtg(f,LOCATION_GRAVE),R.thop(f,LOCATION_GRAVE),"n")
	local function repf(tc,tp) return R.fmon(tc) and tc:IsControler(tp) and tc:IsLocation(LOCATION_MZONE) and tc:IsReason(REASON_EFFECT+REASON_BATTLE) and not tc:IsReason(REASON_REPLACE) end
	local e=R.eff(c,id,nil,EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS,EFFECT_DESTROY_REPLACE,LOCATION_GRAVE)
	e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return e:GetHandler():IsAbleToRemove() and eg:IsExists(repf,1,nil,tp) end
		return Duel.SelectEffectYesNo(tp,e:GetHandler(),96)
	end)
	e:SetValue(function(e,tc) return repf(tc,e:GetHandlerPlayer()) end)
	e:SetOperation(function(e) Duel.Remove(e:GetHandler(),POS_FACEUP,REASON_EFFECT) end)
	c:RegisterEffect(e)
end
s.listed_series={0x7c3}
