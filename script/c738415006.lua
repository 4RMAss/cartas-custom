-- Bandivolt Crash Bandicoot
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.crash(c,id)
end
