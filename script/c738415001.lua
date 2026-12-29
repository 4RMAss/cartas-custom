-- Máscara Bandivolt Aku Aku
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.onsummon(c,id,0,CATEGORY_DECKDES,R.milltg(3),R.millop(3))
	R.maskgy(c,id,1)
end
