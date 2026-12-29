-- Máscara Bandivolt Kupuna-Wa
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.sent(c,id,0,1,CATEGORY_TOHAND,R.addtg(function(x) return not x:IsCode(id) end,LOCATION_GRAVE),R.addop(function(x) return not x:IsCode(id) end,LOCATION_GRAVE))
	R.maskgy(c,id,1)
end
