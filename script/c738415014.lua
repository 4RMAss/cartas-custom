-- Bandivolt Caja TNT
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.act(c,id,CATEGORY_DECKDES+CATEGORY_DRAW,R.milltg(3),R.tntop)
end
