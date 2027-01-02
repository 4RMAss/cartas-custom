-- Bibliotecaria Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	R.synchro(c)
	local f=function(tc) return R.isS(tc) and not tc:IsType(TYPE_SYNCHRO) end
	R.onsyn(c,id,0,1,CATEGORY_TOHAND,R.thtg(f,LOCATION_GRAVE),function(e,tp) R.thdo(tp,f,LOCATION_GRAVE) end)
end
s.listed_series={0x7c3}
