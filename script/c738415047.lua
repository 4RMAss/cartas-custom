-- Bandivolt Máquina del Tiempo
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.act(c,id,CATEGORY_SPECIAL_SUMMON,R.reborntg,R.rebornop(POS_FACEUP))
end
