-- Bandivolt Vida Extra
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.act(c,id,CATEGORY_TODECK+CATEGORY_RECOVER,R.lifetg,R.lifeop)
end
