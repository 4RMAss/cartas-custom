-- Seraph Choir Archangel Gabriel, the Messenger of God
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.synchro(c)
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,SC.SET),1,99)
	SC.trig(c,id,EVENT_SPSUMMON_SUCCESS,function(e) return e:GetHandler():IsSummonType(SUMMON_TYPE_SYNCHRO) end,SC.thtg(SC.st,LOCATION_DECK),SC.thop(SC.st,LOCATION_DECK))
	SC.castigo(c,id,function(e,tp,rc,p,on)
		if not on then return end
		local n=SC.turns(p,2)
		SC.give(e:GetHandler(),rc,EFFECT_CANNOT_ATTACK,nil,RESET_PHASE+PHASE_END,n)
		SC.negate(e:GetHandler(),rc,RESET_PHASE+PHASE_END,n)
	end)
	SC.flush()
end
s.listed_series={SC.SET}
