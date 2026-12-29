-- Bandivolt Warp Room
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.warp(c,id)
end
