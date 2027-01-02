-- Interfaz Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	R.synchro(c)
	local f=R.lvmax(4)
	R.onsyn(c,id,0,1,CATEGORY_SPECIAL_SUMMON,R.sptg(f,LOCATION_HAND),R.spop(f,LOCATION_HAND))
end
s.listed_series={0x7c3}
