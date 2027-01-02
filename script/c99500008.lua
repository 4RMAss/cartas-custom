-- Seraph Choir Scribe
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local function f(c) return SC.mon(c) and not c:IsCode(id) end
	SC.trig(c,id,EVENT_TO_GRAVE,function(e) return e:GetHandler():IsReason(REASON_DESTROY) end,SC.thtg(f,LOCATION_GRAVE),SC.thop(f,LOCATION_GRAVE))
	SC.flush()
end
s.listed_series={SC.SET}
