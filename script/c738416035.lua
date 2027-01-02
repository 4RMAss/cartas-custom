-- Testamentum Las Diez Plagas
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	c:EnableCounterPermit(0x7b2)
	c:SetCounterLimit(0x7b2,5)
	c:SetUniqueOnField(1,0,id)
	local a=R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_FREE_CHAIN)
	a:SetHintTiming(0,TIMING_STANDBY_PHASE)
	c:RegisterEffect(a)
	local s1=R.eff(c,id,nil,EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS,EVENT_PHASE+PHASE_STANDBY,LOCATION_SZONE,nil,nil,nil,nil,function(e) e:GetHandler():AddCounter(0x7b2,1) end)
	s1:SetCountLimit(1)
	c:RegisterEffect(s1)
	local u=R.eff(c,id,nil,EFFECT_TYPE_FIELD,EFFECT_UPDATE_ATTACK,LOCATION_SZONE)
	u:SetTargetRange(0,LOCATION_MZONE)
	u:SetValue(function(e) return -100*e:GetHandler():GetCounter(0x7b2) end)
	c:RegisterEffect(u)
	local q=R.eff(c,id,0,EFFECT_TYPE_QUICK_O,EVENT_FREE_CHAIN,LOCATION_SZONE,CATEGORY_DESTROY,function(e) return e:GetHandler():GetCounter(0x7b2)>=3 end,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return e:GetHandler():IsAbleToGraveAsCost() end
		Duel.SendtoGrave(e:GetHandler(),REASON_COST)
	end,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(aux.TRUE,tp,0,LOCATION_ONFIELD,1,nil) end
		Duel.SetOperationInfo(0,CATEGORY_DESTROY,nil,1,1-tp,LOCATION_ONFIELD)
	end,function(e,tp)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
		Duel.Destroy(Duel.SelectMatchingCard(tp,aux.TRUE,tp,0,LOCATION_ONFIELD,1,1,nil),REASON_EFFECT)
	end)
	q:SetHintTiming(0,TIMINGS_CHECK_MONSTER)
	c:RegisterEffect(q)
end
s.listed_series={0x7b2}
