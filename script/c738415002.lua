-- Máscara Bandivolt Lani-Loli
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.sent(c,id,0,1,CATEGORY_SPECIAL_SUMMON,R.selftg,R.selfop)
	R.maskgy(c,id,1)
end
