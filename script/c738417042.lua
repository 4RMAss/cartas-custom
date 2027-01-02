-- Bot Blindado Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local e=R.eff(c,id,nil,EFFECT_TYPE_FIELD,EFFECT_CANNOT_SELECT_BATTLE_TARGET,LOCATION_MZONE,nil,function(e) return e:GetHandler():IsDefensePos() end)
	e:SetTargetRange(0,LOCATION_MZONE)
	e:SetValue(function(e,tc) return tc~=e:GetHandler() and R.fmon(tc) and tc:IsControler(e:GetHandlerPlayer()) end)
	c:RegisterEffect(e)
end
s.listed_series={0x7c3}
