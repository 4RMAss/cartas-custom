-- Seraph Choir Harbinger
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.proc(c,id,function(tp) return SC.has(tp,SC.fmon,LOCATION_MZONE,nil) end)
	SC.trig(c,id,EVENT_BE_MATERIAL,function(e,tp,eg,ep,ev,re,r) return r==REASON_SYNCHRO end,nil,function(e)
		local sc=e:GetHandler():GetReasonCard()
		if sc and sc:IsFaceup() then SC.give(e:GetHandler(),sc,EFFECT_UPDATE_ATTACK,300) end
	end,true)
	SC.flush()
end
s.listed_series={SC.SET}
