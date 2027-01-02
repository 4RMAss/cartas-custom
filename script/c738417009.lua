-- Bot Soldado Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local f=function(tc) return R.mon(tc) and tc:IsType(TYPE_TUNER) end
	R.onsum(c,id,0,1,CATEGORY_SPECIAL_SUMMON,R.sptg(f,LOCATION_HAND),R.spop(f,LOCATION_HAND),"n")
	R.grant(c,function(h,rc) R.temp(h,rc,EFFECT_PIERCE,nil,RESET_EVENT+RESETS_STANDARD) end)
end
s.listed_series={0x7c3}
