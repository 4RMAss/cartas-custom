-- Bandivolt Rilla Roo
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.handss(c,id,0,1,R.cococon)
	R.sent(c,id,1,2,CATEGORY_DECKDES,R.milltg(2),R.millop(2))
end
