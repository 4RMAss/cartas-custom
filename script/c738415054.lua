-- Bandivolt Ataque de Cajas
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.trap(c,id,CATEGORY_DESTROY+CATEGORY_DECKDES,R.destg(Card.IsSpellTrap,LOCATION_ONFIELD),R.boxop)
end
