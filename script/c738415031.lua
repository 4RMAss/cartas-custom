-- Bandivolt Ripper Roo
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.fusion(c,R.isr,R.isr)
	R.roo(c,id)
	R.standby(c,id,1)
	R.percounter(c,200)
end
