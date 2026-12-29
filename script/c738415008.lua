-- Bandivolt Crunch Bandicoot
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.handss(c,id,0,1,R.crunchcon)
	R.sent(c,id,1,2,CATEGORY_DESTROY,R.destg(R.weak,LOCATION_MZONE),R.desop(R.weak,LOCATION_MZONE))
end
