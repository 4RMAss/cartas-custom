-- Bandivolt Dr. N. Tropy
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.fusion(c,R.isr,R.isr)
	R.quick(c,id,0,CATEGORY_TOHAND,R.bounceany,R.bounceop)
end
