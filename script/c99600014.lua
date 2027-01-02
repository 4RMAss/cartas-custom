-- Oathfallen Elder Dragon
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local function f(c) return OC.mon(c) and c:IsType(TYPE_TUNER) end
	OC.trig(c,id,EVENT_SUMMON_SUCCESS,function(e) return e:GetHandler():IsSummonType(SUMMON_TYPE_TRIBUTE) end,OC.thtg(f,LOCATION_GRAVE),OC.thop(f,LOCATION_GRAVE))
	OC.ign(c,id,OC.cobro(2),function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsPlayerCanDraw(tp,1) end end,function(e,tp) Duel.Draw(tp,1,REASON_EFFECT) end)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
