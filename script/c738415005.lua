-- Máscara Bandivolt Ika-Ika
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.sent(c,id,0,1,CATEGORY_POSITION,R.settg,R.setop)
	R.maskgy(c,id,1)
end
