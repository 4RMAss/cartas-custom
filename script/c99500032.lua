-- Seraph Choir Blessing
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local e=SC.act(c,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return SC.has(tp,SC.fmon,LOCATION_MZONE,nil) end end,
	function(e,tp)
		for tc in Duel.GetMatchingGroup(SC.fmon,tp,LOCATION_MZONE,0,nil):Iter() do
			SC.give(e:GetHandler(),tc,EFFECT_UPDATE_ATTACK,500,RESET_PHASE+PHASE_END)
		end
	end)
	e:SetProperty(EFFECT_FLAG_DAMAGE_STEP)
	e:SetHintTiming(TIMING_DAMAGE_STEP)
	e:SetCondition(aux.StatChangeDamageStepCondition)
	SC.flush()
end
s.listed_series={SC.SET}
