-- Bandivolt Dr. N. Gin
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.fusion(c,R.isr,R.isr)
	R.onfusion(c,id,0,CATEGORY_DESTROY,R.destg(Card.IsSpellTrap,LOCATION_ONFIELD),R.desop(Card.IsSpellTrap,LOCATION_ONFIELD))
	R.standby(c,id,1)
	R.stnegate(c,id,2)
end
