-- Seraph Choir Archangel Remiel, the Thunder of God
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.synchro(c)
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,SC.SET),1,99)
	local function zap(tp,p)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
		local g=Duel.SelectMatchingCard(tp,Card.IsSpellTrap,p,LOCATION_ONFIELD,0,1,1,nil)
		if #g>0 then Duel.Destroy(g,REASON_EFFECT) end
	end
	SC.trig(c,id,EVENT_SPSUMMON_SUCCESS,function(e) return e:GetHandler():IsSummonType(SUMMON_TYPE_SYNCHRO) end,
	function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(Card.IsSpellTrap,tp,0,LOCATION_ONFIELD,1,nil) end end,
	function(e,tp) zap(tp,1-tp) end)
	SC.castigo(c,id,function(e,tp,rc,p,on)
		zap(tp,p)
		if on then SC.give(e:GetHandler(),rc,EFFECT_CANNOT_ATTACK,nil,RESET_PHASE+PHASE_END,SC.turns(p,1)) end
	end)
	SC.flush()
end
s.listed_series={SC.SET}
