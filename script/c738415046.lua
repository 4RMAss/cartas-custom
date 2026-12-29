-- Bandivolt Gema de Color
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	local e=R.act(c,id,CATEGORY_DRAW,R.gemtg,R.gemop)
	e:SetCondition(R.gemcon)
end
