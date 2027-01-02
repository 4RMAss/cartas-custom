-- Testamentum Noé, Constructor del Arca
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	local f=function(tc) return R.lv4(tc) and not tc:IsCode(id) end
	R.onsum(c,id,0,1,CATEGORY_TOHAND,R.thtg(f,LOCATION_DECK),R.thop(f,LOCATION_DECK),true)
end
s.listed_series={0x7b2}
