-- Seraph Choir Calling
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local function f(c) return SC.mon(c) and c:IsLevelBelow(4) end
	SC.act(c,nil,nil,SC.thtg(f,LOCATION_DECK),SC.thop(f,LOCATION_DECK))
	SC.flush()
end
s.listed_series={SC.SET}
