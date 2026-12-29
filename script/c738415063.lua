-- Bandivolt Mapa de Gemas
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	local f=function(x) return x:IsSpellTrap() and not x:IsCode(id) end
	R.act(c,id,CATEGORY_TOHAND+CATEGORY_SEARCH,R.addtg(f,LOCATION_DECK),R.searchmill(f))
end
