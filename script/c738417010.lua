-- Procesador Central Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	R.synchro(c)
	R.onsyn(c,id,0,1,CATEGORY_TOHAND,R.thtg(R.isS,LOCATION_GRAVE),R.thop(R.isS,LOCATION_GRAVE))
	R.asmat(c,id,1,2,CATEGORY_COUNTER,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(function(tc) return R.centro(tc) and tc:IsCanAddCounter(R.CT,1) end,tp,LOCATION_FZONE,0,1,nil) end end,function(e,tp) R.charge(tp,2,R.isC) end)
end
s.listed_series={0x7c3}
