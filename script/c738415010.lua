-- Bandivolt Polar
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.sent(c,id,0,1,CATEGORY_SPECIAL_SUMMON,R.revtg,R.revop)
end
