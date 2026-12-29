-- Bandivolt Dr. Neo Cortex
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.fusion(c,R.isr,R.isr)
	R.onfusion(c,id,0,CATEGORY_DESTROY,R.destg(Card.IsMonster,LOCATION_MZONE),R.desop(Card.IsMonster,LOCATION_MZONE))
	R.quick(c,id,1,CATEGORY_DISABLE+CATEGORY_TOGRAVE,R.distg,R.disop)
end
