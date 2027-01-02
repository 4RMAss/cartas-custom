-- Testamentum La Nueva Jerusalén
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	c:SetUniqueOnField(1,0,id)
	c:RegisterEffect(R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_FREE_CHAIN))
	local n=R.eff(c,id,0,EFFECT_TYPE_FIELD,EFFECT_EXTRA_SUMMON_COUNT,LOCATION_SZONE)
	n:SetTargetRange(LOCATION_HAND+LOCATION_MZONE,0)
	n:SetTarget(function(e,tc) return R.isT(tc) end)
	c:RegisterEffect(n)
	local h=R.eff(c,id,1,EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_F,EVENT_PHASE+PHASE_END,LOCATION_SZONE,CATEGORY_RECOVER,function(e,tp) return Duel.GetTurnPlayer()==tp and R.has(tp,R.xyz) end,nil,nil,function(e,tp)
		if not e:GetHandler():IsRelateToEffect(e) then return end
		Duel.Recover(tp,500*Duel.GetMatchingGroupCount(R.xyz,tp,LOCATION_MZONE,0,nil),REASON_EFFECT)
	end)
	h:SetCountLimit(1)
	c:RegisterEffect(h)
end
s.listed_series={0x7b2}
