-- Overclock Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	c:SetUniqueOnField(1,0,id)
	local a=R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_FREE_CHAIN)
	c:RegisterEffect(a)
	local u=R.eff(c,id,nil,EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS,EVENT_SPSUMMON_SUCCESS,LOCATION_SZONE,nil,nil,nil,nil,function(e,tp,eg)
		for tc in eg:Iter() do
			if R.syn(tc) and tc:IsSummonType(SUMMON_TYPE_SYNCHRO) and tc:IsSummonPlayer(tp) then R.temp(e:GetHandler(),tc,EFFECT_UPDATE_ATTACK,300,RESET_EVENT+RESETS_STANDARD) end
		end
	end)
	c:RegisterEffect(u)
end
s.listed_series={0x7c3}
