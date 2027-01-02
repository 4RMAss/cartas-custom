-- Seraph Choir War Angel
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.synchro(c)
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,SC.SET),1,99)
	SC.trig(c,id,EVENT_BATTLE_DESTROYING,aux.bdocon,nil,function(e,tp) Duel.Damage(1-tp,500,REASON_EFFECT) end,true)
	SC.castigo(c,id,function(e,tp,rc,p,on) if on then SC.give(e:GetHandler(),rc,EFFECT_UPDATE_ATTACK,-800) end end)
	SC.flush()
end
s.listed_series={SC.SET}
