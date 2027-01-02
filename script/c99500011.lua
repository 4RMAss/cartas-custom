-- Seraph Choir Lancer
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.trig(c,id,EVENT_BATTLE_START,function(e)
		local c=e:GetHandler() local bc=c:GetBattleTarget()
		return c==Duel.GetAttacker() and bc and bc:IsDefensePos()
	end,nil,function(e)
		local bc=e:GetHandler():GetBattleTarget()
		if bc and bc:IsRelateToBattle() then Duel.Destroy(bc,REASON_EFFECT) end
	end,true)
	SC.flush()
end
s.listed_series={SC.SET}
