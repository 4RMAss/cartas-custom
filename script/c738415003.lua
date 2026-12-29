-- Máscara Bandivolt Akano
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.sent(c,id,0,1,CATEGORY_DESTROY,R.destg(Card.IsSpellTrap,LOCATION_ONFIELD),R.desop(Card.IsSpellTrap,LOCATION_ONFIELD))
	R.maskgy(c,id,1)
end
