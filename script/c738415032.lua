-- Bandivolt Máscaras Cuánticas
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.fusion(c,R.ism,R.ism)
	R.entry(c,id,3)
	R.untarget(c)
	R.quick(c,id,1,CATEGORY_REMOVE,R.rmtg,R.rmop,true)
end
