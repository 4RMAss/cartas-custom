-- Bandivolt Giro Tornado
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.trap(c,id,CATEGORY_TOHAND,R.bouncetg,R.bounceop)
end
