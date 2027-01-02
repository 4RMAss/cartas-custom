-- Bot Espadachín Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local e=R.eff(c,id,nil,EFFECT_TYPE_SINGLE,EFFECT_UPDATE_ATTACK,LOCATION_MZONE,nil,function(e)
		local bc=e:GetHandler():GetBattleTarget()
		local ph=Duel.GetCurrentPhase()
		return (ph==PHASE_DAMAGE or ph==PHASE_DAMAGE_CAL) and bc~=nil and bc:IsSummonType(SUMMON_TYPE_SPECIAL)
	end,nil,nil,nil,EFFECT_FLAG_SINGLE_RANGE)
	e:SetValue(300)
	c:RegisterEffect(e)
end
s.listed_series={0x7c3}
