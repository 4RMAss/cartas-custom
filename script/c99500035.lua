-- Seraph Choir Barrier
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.act(c)
	SC.field(c,LOCATION_SZONE,EFFECT_CANNOT_ATTACK_ANNOUNCE,0,LOCATION_MZONE,function(e,c)
		local g=Duel.GetMatchingGroup(SC.fmon,e:GetHandlerPlayer(),LOCATION_MZONE,0,nil)
		if not SC.has(e:GetHandlerPlayer(),SC.arch,LOCATION_MZONE,nil) or #g==0 then return false end
		local _,m=g:GetMaxGroup(Card.GetAttack)
		return c:GetAttack()<m
	end)
	SC.flush()
end
s.listed_series={SC.SET}
