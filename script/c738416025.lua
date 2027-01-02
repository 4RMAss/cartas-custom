-- Testamentum Samuel, el Niño Llamado
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	R.onsum(c,id,0,0,CATEGORY_TOHAND,R.looktg,R.lookop(function(tc) return R.isT(tc) and tc:IsSpellTrap() end),false)
end
s.listed_series={0x7b2}
