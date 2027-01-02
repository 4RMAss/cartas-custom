-- Mente Colmena Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	R.synchro(c)
	local t=R.eff(c,id,nil,EFFECT_TYPE_FIELD,EFFECT_CANNOT_BE_EFFECT_TARGET,LOCATION_MZONE)
	t:SetTargetRange(LOCATION_MZONE,0)
	t:SetTarget(function(e,tc) return tc~=e:GetHandler() and R.fmon(tc) end)
	t:SetValue(aux.tgoval)
	c:RegisterEffect(t)
	local mc=R.eff(c,id,nil,EFFECT_TYPE_SINGLE,EFFECT_MATERIAL_CHECK)
	mc:SetValue(function(e,h)
		local n=h:GetMaterial():FilterCount(function(tc) return not tc:IsType(TYPE_TUNER) end,nil)
		e:SetLabel(n)
	end)
	c:RegisterEffect(mc)
	local a=R.eff(c,id,nil,EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS,EVENT_SPSUMMON_SUCCESS,nil,nil,function(e) return e:GetHandler():IsSummonType(SUMMON_TYPE_SYNCHRO) end,nil,nil,function(e)
		local h=e:GetHandler()
		if mc:GetLabel()>=2 then R.temp(h,h,EFFECT_EXTRA_ATTACK,1,RESET_EVENT+RESETS_STANDARD) end
	end)
	c:RegisterEffect(a)
	local i=R.eff(c,id,0,EFFECT_TYPE_IGNITION,nil,LOCATION_MZONE,CATEGORY_COUNTER,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(function(tc) return R.centro(tc) and tc:IsCanAddCounter(R.CT,1) end,tp,LOCATION_FZONE,0,1,nil) end end,function(e,tp) R.charge(tp,2,R.isC) end)
	i:SetCountLimit(1)
	c:RegisterEffect(i)
end
s.listed_series={0x7c3}
