-- Seraph Choir Banishment
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.act(c,EVENT_ATTACK_ANNOUNCE,function(e,tp) return Duel.GetAttacker():IsControler(1-tp) and SC.has(tp,SC.fmon,LOCATION_MZONE,nil) end,
	function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.GetAttacker():IsAbleToHand() end end,
	function() local a=Duel.GetAttacker() if a:IsRelateToBattle() then Duel.SendtoHand(a,nil,REASON_EFFECT) end end)
	SC.flush()
end
s.listed_series={SC.SET}
