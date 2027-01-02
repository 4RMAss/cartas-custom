-- Seraph Choir Sanctuary
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.act(c,EVENT_ATTACK_ANNOUNCE,function(e,tp) return Duel.GetAttacker():IsControler(1-tp) end,nil,
	function(e,tp) if Duel.NegateAttack() then Duel.Recover(tp,500,REASON_EFFECT) end end)
	SC.flush()
end
s.listed_series={SC.SET}
