-- Seraph Choir Dawn Angel
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.synchro(c)
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,SC.SET),1,99)
	SC.trig(c,id,EVENT_SPSUMMON_SUCCESS,function(e) return e:GetHandler():IsSummonType(SUMMON_TYPE_SYNCHRO) end,nil,function(e,tp) Duel.Recover(tp,800,REASON_EFFECT) end,true)
	SC.castigo(c,id,function(e,tp,rc,p,on)
		local code=rc:GetCode()
		if on then Duel.SendtoHand(rc,nil,REASON_EFFECT) end
		SC.ban_name(e:GetHandler(),p,code,RESET_PHASE+PHASE_END,SC.turns(p,2))
	end)
	SC.flush()
end
s.listed_series={SC.SET}
