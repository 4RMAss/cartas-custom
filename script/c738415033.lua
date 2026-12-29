-- Bandivolt Uka Uka, Máscara del Caos
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.fusion(c,R.isfus,R.ism)
	R.entry(c,id,1)
	R.negate(c,id,1)
	R.standby(c,id,2)
end
