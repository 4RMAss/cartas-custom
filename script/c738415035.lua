-- Máscara Bandivolt Dorada
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.sent(c,id,0,1,CATEGORY_COUNTER,R.cttg,R.ctop(1))
	R.maskgy(c,id,1)
end
