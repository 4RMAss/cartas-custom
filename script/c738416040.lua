-- Testamentum Armagedón
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	local big=function(tc) return R.xyz(tc) and (tc:IsRank(6) or tc:IsRank(8)) end
	local low=function(tc,atk) return tc:IsFacedown() or tc:GetAttack()<atk end
	local function maxatk(tp) local g=Duel.GetMatchingGroup(big,tp,LOCATION_MZONE,0,nil) if #g==0 then return -1 end local _,v=g:GetMaxGroup(Card.GetAttack) return v end
	local a=R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_FREE_CHAIN,nil,CATEGORY_DESTROY,function(e,tp) return R.has(tp,big) end,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(low,tp,0,LOCATION_MZONE,1,nil,maxatk(tp)) end
		Duel.SetOperationInfo(0,CATEGORY_DESTROY,Duel.GetMatchingGroup(low,tp,0,LOCATION_MZONE,nil,maxatk(tp)),1,0,0)
		local d=R.eff(e:GetHandler(),id,nil,EFFECT_TYPE_FIELD,EFFECT_CANNOT_DIRECT_ATTACK)
		d:SetTargetRange(LOCATION_MZONE,0)
		d:SetReset(RESET_PHASE+PHASE_END)
		Duel.RegisterEffect(d,tp)
	end,function(e,tp)
		local g=Duel.GetMatchingGroup(low,tp,0,LOCATION_MZONE,nil,maxatk(tp))
		Duel.Destroy(g,REASON_EFFECT)
	end)
	a:SetCountLimit(1,id,EFFECT_COUNT_CODE_DUEL+EFFECT_COUNT_CODE_OATH)
	a:SetHintTiming(0,TIMINGS_CHECK_MONSTER+TIMING_BATTLE_START)
	c:RegisterEffect(a)
end
s.listed_series={0x7b2}
