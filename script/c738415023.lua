-- Bandivolt Tiny Gladiador
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.fusion(c,R.code(738415011),R.isr)
	R.gladiator(c)
	R.percounter(c,200)
	R.battlecounter(c,id,0)
end
