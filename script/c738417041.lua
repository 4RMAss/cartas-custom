-- Reloj Interno Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local e=R.eff(c,id,nil,EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS,EVENT_BATTLE_DESTROYED,nil,nil,nil,nil,nil,function(e,tp)
		local tp=e:GetHandler():GetPreviousControler()
		local d=Effect.CreateEffect(e:GetHandler())
		d:SetType(EFFECT_TYPE_FIELD)
		d:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
		d:SetCode(EFFECT_AVOID_BATTLE_DAMAGE)
		d:SetTargetRange(1,0)
		d:SetValue(1)
		d:SetReset(RESET_PHASE+PHASE_END)
		Duel.RegisterEffect(d,tp)
	end)
	c:RegisterEffect(e)
end
s.listed_series={0x7c3}
