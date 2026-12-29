-- Máscara Bandivolt Rastreadora
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	R.sent(c,id,0,1,CATEGORY_TOHAND,R.addtg(function(x) return x:IsSetCard(0x17a1) and not x:IsCode(id) end,LOCATION_DECK),R.addop(function(x) return x:IsSetCard(0x17a1) and not x:IsCode(id) end,LOCATION_DECK))
	R.maskgy(c,id,1)
end
