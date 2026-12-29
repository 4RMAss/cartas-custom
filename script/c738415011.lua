-- Bandivolt Tiny Tiger
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.tiny(c,id,0,1)
	R.sent(c,id,1,2,CATEGORY_DECKDES,R.milltg(2),R.millop(2))
end
