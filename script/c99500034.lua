-- Seraph Choir Ascension
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.act(c)
	SC.field(c,LOCATION_SZONE,EFFECT_EXTRA_SUMMON_COUNT,LOCATION_HAND+LOCATION_MZONE,0,function(e,c) return c:IsSetCard(SC.SET) and c:IsLevelBelow(3) end)
	SC.flush()
end
s.listed_series={SC.SET}
