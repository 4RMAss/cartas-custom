-- Bandivolt Cristal de Poder
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.act(c,id,CATEGORY_TOGRAVE,R.gravetg,R.graveop)
end
