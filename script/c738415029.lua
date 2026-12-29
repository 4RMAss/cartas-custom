-- Bandivolt Dr. Nitrus Brio
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.fusion(c,R.isr,R.isr)
	R.ign(c,id,0,CATEGORY_DECKDES,R.milltg(3),R.millop(3))
	R.ign(c,id,1,CATEGORY_SPECIAL_SUMMON,R.revtg,R.revop)
end
