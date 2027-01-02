-- Seraph Choir Elder Dragon
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local function f(c) return SC.mon(c) and c:IsType(TYPE_TUNER) end
	SC.trig(c,id,EVENT_SUMMON_SUCCESS,function(e) return e:GetHandler():IsSummonType(SUMMON_TYPE_TRIBUTE) end,SC.thtg(f,LOCATION_GRAVE),SC.thop(f,LOCATION_GRAVE))
	SC.flush()
end
s.listed_series={SC.SET}
