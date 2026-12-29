-- Bandivolt Bazooka Wumpa
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.bazooka(c,id)
	R.sent(c,id,1,1,CATEGORY_DAMAGE,R.dmgtg(500),R.dmgop(500))
end
