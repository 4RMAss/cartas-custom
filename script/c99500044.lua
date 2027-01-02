-- Seraph Choir Arcane Angel
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.synchro(c)
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,SC.SET),1,99)
	SC.trig(c,id,EVENT_SPSUMMON_SUCCESS,function(e) return e:GetHandler():IsSummonType(SUMMON_TYPE_SYNCHRO) end,SC.thtg(SC.spell,LOCATION_GRAVE),SC.thop(SC.spell,LOCATION_GRAVE))
	SC.castigo(c,id,function(e,tp,rc,p,on) if on then SC.negate(e:GetHandler(),rc) end end)
	SC.flush()
end
s.listed_series={SC.SET}
