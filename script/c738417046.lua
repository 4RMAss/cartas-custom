-- Dron Escolta Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local e=R.eff(c,id,nil,EFFECT_TYPE_SINGLE,EFFECT_INDESTRUCTABLE_COUNT)
	e:SetCountLimit(1)
	e:SetValue(function(e,re,r) return (r&REASON_BATTLE)~=0 end)
	c:RegisterEffect(e)
end
s.listed_series={0x7c3}
