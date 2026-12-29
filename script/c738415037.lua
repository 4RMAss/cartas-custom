-- Bandivolt Fake Crash
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.onsummon(c,id,0,CATEGORY_TOGRAVE,R.gravetg,R.graveop)
	R.sent(c,id,1,2,CATEGORY_DAMAGE,R.dmgtg(500),R.dmgop(500))
end
