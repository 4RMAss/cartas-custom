-- Bandivolt Caja de Hierro
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.trap(c,id,CATEGORY_COUNTER,R.cttg,R.ctop(2))
end
