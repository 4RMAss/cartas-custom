-- Oathfallen Shieldbearer
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local function cond(e,tp)
		local t=Duel.GetAttackTarget()
		return Duel.GetAttacker():IsControler(1-tp) and t and t~=e:GetHandler() and t:IsControler(tp) and OC.fmon(t)
	end
	for _,range in ipairs({LOCATION_HAND,LOCATION_MZONE}) do
		local e=Effect.CreateEffect(c)
		e:SetDescription(aux.Stringid(id,0))
		e:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_O)
		e:SetCode(EVENT_ATTACK_ANNOUNCE)
		e:SetRange(range)
		e:SetCondition(cond)
		if range==LOCATION_HAND then
			e:SetCountLimit(1,id)
			e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and e:GetHandler():IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP_DEFENSE) end end)
			e:SetOperation(function(e,tp) local c=e:GetHandler() if c:IsRelateToEffect(e) then Duel.SpecialSummon(c,0,tp,tp,false,false,POS_FACEUP_DEFENSE) end end)
		else
			e:SetOperation(function(e) local c=e:GetHandler() if c:IsRelateToEffect(e) then Duel.ChangeAttackTarget(c) end end)
		end
		c:RegisterEffect(e)
	end
	local d=Effect.CreateEffect(c)
	d:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
	d:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
	d:SetRange(LOCATION_MZONE)
	d:SetCode(EFFECT_DESTROY_REPLACE)
	d:SetCountLimit(1)
	d:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return not e:GetHandler():IsReason(REASON_REPLACE) and OC.can(tp,1) end
		if Duel.SelectEffectYesNo(tp,e:GetHandler(),96) then OC.pay(tp,1) return true end
		return false
	end)
	c:RegisterEffect(d)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
