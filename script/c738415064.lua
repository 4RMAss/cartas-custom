-- Bandivolt Cajas Rebotadoras
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.act(c,id,CATEGORY_DECKDES,R.milltg(4),R.millop(4))
end
