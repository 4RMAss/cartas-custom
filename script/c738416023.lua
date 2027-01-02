-- Testamentum Pedro, la Roca
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	R.onsum(c,id,0,0,CATEGORY_SPECIAL_SUMMON,R.sptg(R.lv4,LOCATION_GRAVE,POS_FACEUP_DEFENSE),R.spop(R.lv4,LOCATION_GRAVE,POS_FACEUP_DEFENSE),false)
	R.mat(c,EFFECT_UPDATE_ATTACK,300)
	R.mat(c,EFFECT_UPDATE_DEFENSE,300)
end
s.listed_series={0x7b2}
