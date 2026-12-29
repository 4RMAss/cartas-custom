-- Bandivolt Megumi
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.onsummon(c,id,0,CATEGORY_TOHAND,R.addtg(Card.IsSpellTrap,LOCATION_DECK),R.addop(Card.IsSpellTrap,LOCATION_DECK))
	R.sent(c,id,1,2,CATEGORY_RECOVER,R.truetg,R.heal(800))
end
