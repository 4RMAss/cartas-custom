-- Bandivolt Dingodile
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.fusion(c,R.isr,R.isr)
	R.onfusion(c,id,0,CATEGORY_DAMAGE,R.burntg,R.burnop)
	R.ign(c,id,1,CATEGORY_DECKDES+CATEGORY_DAMAGE,R.milltg(1),R.millburn)
end
