-- Bandivolt Coco Bandicoot
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.coco(c,id)
end
