-- Máscara Bandivolt Invencible
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.sent(c,id,0,1,0,R.truetg,R.shieldall)
	R.maskgy(c,id,1)
end
