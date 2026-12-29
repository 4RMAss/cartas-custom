-- Bandivolt Portal del Tiempo
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.act(c,id,CATEGORY_TOHAND+CATEGORY_SEARCH,R.addtg(R.ismask,LOCATION_DECK),R.searchmill(R.ismask))
end
