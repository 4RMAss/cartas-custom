-- Oathfallen Astaroth, the Grand Duke of Hell
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	c:EnableReviveLimit()
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,OC.SET),1,99)
	OC.require(c,function(c) return c:IsSetCard(0x2f6a) and c:IsMonster() and (c:IsFaceup() or c:IsLocation(LOCATION_GRAVE)) end)
	local p=Effect.CreateEffect(c)
	p:SetType(EFFECT_TYPE_SINGLE)
	p:SetCode(EFFECT_PIERCE)
	c:RegisterEffect(p)
	OC.ign(c,id,function(e,tp,eg,ep,ev,re,r,rp,chk)
		local c=e:GetHandler()
		if chk==0 then return OC.can(tp,5) and c:GetAttackAnnouncedCount()==0 end
		OC.pay(tp,5)
		OC.give(c,c,EFFECT_CANNOT_ATTACK_ANNOUNCE,nil,RESET_PHASE+PHASE_END)
	end,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(Card.IsSpellTrap,tp,0,LOCATION_ONFIELD,1,nil) end end,
	function(e,tp) Duel.Destroy(Duel.GetMatchingGroup(Card.IsSpellTrap,tp,0,LOCATION_ONFIELD,nil),REASON_EFFECT) end)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
