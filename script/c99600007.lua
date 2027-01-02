-- Oathfallen Notary
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local tg,op=OC.pick1(function(c) return OC.fmon(c) and c:HasLevel() end,LOCATION_MZONE,0,function(e,tp,tc)
		OC.give(e:GetHandler(),tc,EFFECT_UPDATE_LEVEL,Duel.AnnounceNumber(tp,table.unpack(tc:GetLevel()>2 and {-2,-1,1,2} or (tc:GetLevel()==2 and {-1,1,2} or {1,2}))),RESET_PHASE+PHASE_END)
	end)
	OC.ign(c,id,OC.cobro(1),tg,op,EFFECT_FLAG_CARD_TARGET)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
