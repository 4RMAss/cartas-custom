-- Oathfallen Wyrm
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local function f(c,e,tp) return OC.mon(c) and c:IsAttackBelow(1500) and c:IsCanBeSpecialSummoned(e,0,tp,false,false) end
	OC.trig(c,id,EVENT_BATTLE_DESTROYED,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and OC.has(tp,f,LOCATION_DECK,nil,e,tp) end
	end,function(e,tp)
		if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end
		local g=OC.pick(tp,HINTMSG_SPSUMMON,f,LOCATION_DECK,0,nil,e,tp)
		if #g>0 then Duel.SpecialSummon(g,0,tp,tp,false,false,POS_FACEUP) end
	end)
	OC.trig(c,id,EVENT_DESTROYED,nil,nil,function(e,tp) OC.add(tp,1) end,true)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
