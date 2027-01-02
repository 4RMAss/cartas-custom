-- Guía Virtual Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local f=R.lvmax(4)
	R.onsum(c,id,0,1,CATEGORY_SPECIAL_SUMMON,R.sptg(f,LOCATION_GRAVE,POS_FACEUP_DEFENSE),R.spop(f,LOCATION_GRAVE,POS_FACEUP_DEFENSE,true),"n")
end
s.listed_series={0x7c3}
