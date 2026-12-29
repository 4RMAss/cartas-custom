-- Bandivolt Crash Turbo
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.onsummon(c,id,0,CATEGORY_TOHAND,R.addtg(Card.IsSpell,LOCATION_DECK),R.addop(Card.IsSpell,LOCATION_DECK))
	R.sent(c,id,1,2,CATEGORY_DAMAGE,R.dmgtg(500),R.dmgop(500))
end
