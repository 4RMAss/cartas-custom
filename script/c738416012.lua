-- Testamentum José, el Soñador
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	R.handproc(c,id,0,function(tp) return Duel.GetFieldGroupCount(tp,0,LOCATION_MZONE)>Duel.GetFieldGroupCount(tp,LOCATION_MZONE,0) end)
	R.onsum(c,id,0,1,CATEGORY_TOHAND,R.looktg,R.lookop(R.isT),true)
end
s.listed_series={0x7b2}
