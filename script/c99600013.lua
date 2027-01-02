-- Oathfallen Hexweaver
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local tg,op=OC.pick1(Card.IsFaceup,0,LOCATION_MZONE,function(e,tp,tc)
		OC.give(e:GetHandler(),tc,EFFECT_UPDATE_ATTACK,-math.min(OC.count(tp)*100,500),RESET_PHASE+PHASE_END)
	end)
	local e=OC.trig(c,id,EVENT_SUMMON_SUCCESS,nil,tg,op)
	e:SetProperty(EFFECT_FLAG_CARD_TARGET+EFFECT_FLAG_DELAY)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
