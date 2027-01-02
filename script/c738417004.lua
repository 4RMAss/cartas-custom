-- Asistente Beta Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local f=function(tc) return R.mon(tc) and tc:IsLevelBelow(4) and not tc:IsType(TYPE_TUNER) end
	R.onsum(c,id,0,1,CATEGORY_TOHAND,R.thtg(f,LOCATION_DECK),R.thop(f,LOCATION_DECK),"n")
	R.asmat(c,id,1,2,CATEGORY_COUNTER,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(function(tc) return R.fs(tc) and tc:IsCanAddCounter(R.CT,1) end,tp,LOCATION_ONFIELD,0,1,nil) end end,function(e,tp) R.charge(tp,1) end)
end
s.listed_series={0x7c3}
