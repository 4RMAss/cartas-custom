-- Bot Mensajero Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local f=function(tc) return R.mon(tc) and tc:IsType(TYPE_TUNER) end
	R.asmat(c,id,0,1,CATEGORY_TOHAND,R.thtg(f,LOCATION_GRAVE),R.thop(f,LOCATION_GRAVE))
end
s.listed_series={0x7c3}
