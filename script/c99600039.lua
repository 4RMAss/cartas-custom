-- Oathfallen Chains of Debt
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	OC.act(c,EVENT_ATTACK_ANNOUNCE,function(e,tp) return Duel.GetAttacker():IsControler(1-tp) end,
	function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.GetAttacker():IsOnField() end Duel.SetTargetCard(Duel.GetAttacker()) end,
	function(e) local c=e:GetHandler() local tc=Duel.GetFirstTarget() if c:IsRelateToEffect(e) and tc and tc:IsRelateToEffect(e) then c:SetCardTarget(tc) Duel.NegateAttack() end end)
	local tg=function(e,c) return e:GetHandler():IsHasCardTarget(c) end
	OC.field(c,LOCATION_SZONE,EFFECT_CANNOT_ATTACK,LOCATION_MZONE,LOCATION_MZONE,tg)
	OC.field(c,LOCATION_SZONE,EFFECT_CANNOT_CHANGE_POSITION,LOCATION_MZONE,LOCATION_MZONE,tg)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
