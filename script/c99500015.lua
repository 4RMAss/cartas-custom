-- Seraph Choir Protector
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.proc(c,id,function(tp) return SC.has(tp,SC.fmon,LOCATION_MZONE,nil) end)
	SC.field(c,LOCATION_MZONE,EFFECT_CANNOT_SELECT_BATTLE_TARGET,0,LOCATION_MZONE,nil,function(e,c) return c~=e:GetHandler() and SC.fmon(c) end,function(e) return e:GetHandler():IsDefensePos() end)
	SC.flush()
end
s.listed_series={SC.SET}
