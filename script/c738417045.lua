-- Bot Gigante Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local e=R.eff(c,id,nil,EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS,EVENT_BATTLE_DESTROYED,nil,nil,nil,nil,nil,function(e)
		local rc=e:GetHandler():GetReasonCard()
		if rc and rc:IsRelateToBattle() and rc:IsFaceup() then R.temp(e:GetHandler(),rc,EFFECT_UPDATE_ATTACK,-500,RESET_EVENT+RESETS_STANDARD) end
	end)
	c:RegisterEffect(e)
end
s.listed_series={0x7c3}
