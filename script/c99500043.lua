-- Seraph Choir Shield Angel
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.synchro(c)
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,SC.SET),1,99)
	local e=SC.field(c,LOCATION_MZONE,EFFECT_INDESTRUCTABLE_COUNT,LOCATION_MZONE,0,function(e,c) return c~=e:GetHandler() and c:IsSetCard(SC.SET) end,
	function(e,re,r,rp) return (r&REASON_BATTLE)~=0 end)
	e:SetCountLimit(1)
	SC.castigo(c,id,function(e,tp,rc,p,on)
		if not on then return end
		Duel.ChangePosition(rc,POS_FACEUP_DEFENSE)
		SC.give(e:GetHandler(),rc,EFFECT_CANNOT_CHANGE_POSITION,nil,RESET_PHASE+PHASE_END,SC.turns(p,2))
	end)
	SC.flush()
end
s.listed_series={SC.SET}
