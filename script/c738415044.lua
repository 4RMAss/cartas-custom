-- Bandivolt Papu Papu
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.tiny(c,id,0,1)
	R.sent(c,id,1,2,CATEGORY_TODECK,R.recycletg,R.recycleop)
end
