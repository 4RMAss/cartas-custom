-- Oathfallen Summons
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local function f(c) return OC.mon(c) and c:IsLevelBelow(4) end
	OC.act(c,nil,nil,OC.thtg(f,LOCATION_DECK),OC.thop(f,LOCATION_DECK))
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
