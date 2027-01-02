-- Oathfallen Last Bargain
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local e=OC.act(c,nil,function(e,tp) return Duel.IsExistingMatchingCard(function(c) return OC.fmon(c) and c:IsType(TYPE_SYNCHRO) end,tp,LOCATION_MZONE,0,1,nil) end,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return OC.canadd(tp) end end,function(e,tp) OC.add(tp,3) end)
	e:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
