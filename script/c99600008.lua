-- Oathfallen Archivist
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local function f(c) return c:IsSetCard(OC.CON) end
	OC.trig(c,id,EVENT_TO_GRAVE,function(e) return e:GetHandler():IsReason(REASON_DESTROY) end,OC.thtg(f,LOCATION_GRAVE),OC.thop(f,LOCATION_GRAVE))
	local function src(c,tp) return OC.con(c) and c:GetCounter(OC.CT)>0 and Duel.IsExistingMatchingCard(OC.room,tp,LOCATION_SZONE,0,1,c) end
	OC.ign(c,id,nil,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return OC.has(tp,src,LOCATION_SZONE,nil,tp) end end,function(e,tp)
		local a=OC.pick(tp,HINTMSG_TARGET,src,LOCATION_SZONE,0,nil,tp):GetFirst()
		if not a then return end
		local b=OC.pick(tp,HINTMSG_COUNTER,OC.room,LOCATION_SZONE,0,a):GetFirst()
		if b and a:RemoveCounter(tp,OC.CT,1,REASON_EFFECT) then b:AddCounter(OC.CT,1) end
	end)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
