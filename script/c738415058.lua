-- Bandivolt Coco Portátil
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	local f=function(x) return x:IsMonster() and not x:IsCode(id) end
	R.onsummon(c,id,0,CATEGORY_TOHAND,R.addtg(f,LOCATION_DECK),R.addop(f,LOCATION_DECK))
	R.sent(c,id,1,2,CATEGORY_RECOVER,R.truetg,R.heal(800))
end
