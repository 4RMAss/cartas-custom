-- Seraph Choir Drake
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local function f(c,e,tp) return SC.mon(c) and c:IsAttackBelow(1500) and c:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP_ATTACK) end
	SC.trig(c,id,EVENT_BATTLE_DESTROYED,function(e) return e:GetHandler():IsLocation(LOCATION_GRAVE) end,
	function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and SC.has(tp,f,LOCATION_DECK,nil,e,tp) end
		Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_DECK)
	end,function(e,tp)
		if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end
		local g=SC.pick(tp,HINTMSG_SPSUMMON,f,LOCATION_DECK,0,nil,e,tp)
		if #g>0 then Duel.SpecialSummon(g,0,tp,tp,false,false,POS_FACEUP_ATTACK) end
	end)
	SC.flush()
end
s.listed_series={SC.SET}
