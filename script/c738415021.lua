-- Bandivolt Coco Hacker
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.fusion(c,R.code(738415007),R.isr)
	R.onfusion(c,id,0,CATEGORY_DRAW,R.draw1tg,R.draw1op)
	R.ign(c,id,1,CATEGORY_DRAW,R.drawtg,R.drawop)
end
