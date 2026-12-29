-- Bandivolt Crunch Biónico
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.fusion(c,R.code(738415008),R.isr)
	R.ign(c,id,0,CATEGORY_DESTROY,R.destg(Card.IsMonster,LOCATION_MZONE),R.desop(Card.IsMonster,LOCATION_MZONE))
	R.standby(c,id,1)
end
