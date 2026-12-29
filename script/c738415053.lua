-- Bandivolt Gravedad Lunar
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.lunar(c,id)
end
