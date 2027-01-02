-- Seraph Choir Lyre
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.trig(c,id,EVENT_SUMMON_SUCCESS,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(Card.IsCanChangePosition,tp,0,LOCATION_MZONE,1,nil) end
	end,function(e,tp)
		local g=SC.pick(tp,HINTMSG_POSCHANGE,Card.IsCanChangePosition,0,LOCATION_MZONE,nil)
		if #g>0 then Duel.ChangePosition(g,POS_FACEUP_DEFENSE,POS_FACEDOWN_DEFENSE,POS_FACEUP_ATTACK,POS_FACEUP_ATTACK) end
	end)
	SC.flush()
end
s.listed_series={SC.SET}
