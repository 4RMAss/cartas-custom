-- Máscara Bandivolt Doble
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.sent(c,id,0,1,CATEGORY_DECKDES,R.milltg(2),R.millop(2))
	R.maskgy(c,id,1)
end
