-- Red Neuronal Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	c:SetUniqueOnField(1,0,id)
	local a=R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_FREE_CHAIN)
	c:RegisterEffect(a)
	local u=R.eff(c,id,nil,EFFECT_TYPE_FIELD,EFFECT_UPDATE_DEFENSE,LOCATION_SZONE)
	u:SetTargetRange(LOCATION_MZONE,0)
	u:SetTarget(function(e,tc) return R.syn(tc) end)
	u:SetValue(200)
	c:RegisterEffect(u)
	local b=R.eff(c,id,nil,EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS,EVENT_BATTLE_DESTROYING,LOCATION_SZONE,nil,nil,nil,nil,function(e,tp,eg)
		if not eg:IsExists(function(tc) return R.isS(tc) and tc:IsControler(tp) end,1,nil) then return end
		local fc=Duel.GetFieldCard(tp,LOCATION_FZONE,0)
		if fc and R.centro(fc) then fc:AddCounter(R.CT,1) end
	end)
	c:RegisterEffect(b)
end
s.listed_series={0x7c3}
