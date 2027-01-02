-- Chat Aprendiz Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	R.onsum(c,id,0,1,CATEGORY_COUNTER,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(function(tc) return R.centro(tc) and tc:IsCanAddCounter(R.CT,1) end,tp,LOCATION_FZONE,0,1,nil) end end,function(e,tp) R.charge(tp,1,R.isC) end,"ns")
	local e=R.eff(c,id,1,EFFECT_TYPE_IGNITION,nil,LOCATION_HAND,CATEGORY_TOHAND,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return e:GetHandler():IsDiscardable() end
		Duel.SendtoGrave(e:GetHandler(),REASON_COST+REASON_DISCARD)
	end,R.thtg(R.isC,LOCATION_DECK+LOCATION_GRAVE),R.thop(R.isC,LOCATION_DECK+LOCATION_GRAVE))
	R.reg(c,e,2)
end
s.listed_series={0x7c3}
