-- Oathfallen Contract of Wrath
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	c:EnableCounterPermit(OC.CT)
	c:SetCounterLimit(OC.CT,5)
	c:SetUniqueOnField(1,0,id)
	OC.act(c,nil,nil,nil,function(e) local c=e:GetHandler() if c:IsRelateToEffect(e) then c:AddCounter(OC.CT,1) end end)
	for _,code in ipairs({EVENT_PHASE+PHASE_STANDBY,EVENT_BATTLE_DESTROYING}) do
		local e=Effect.CreateEffect(c)
		e:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
		e:SetCode(code)
		e:SetRange(LOCATION_SZONE)
		if code~=EVENT_BATTLE_DESTROYING then e:SetCountLimit(1) end
		e:SetOperation(function(e,tp,eg)
			if code==EVENT_BATTLE_DESTROYING then
				if not eg:IsExists(function(c) return c:IsSetCard(OC.SET) and c:IsControler(tp) end,1,nil) then return end
			elseif Duel.GetTurnPlayer()~=tp then return end
			e:GetHandler():AddCounter(OC.CT,1)
		end)
		c:RegisterEffect(e)
	end
	local function mine(n)
		return function(e,tp,eg,ep,ev,re,r,rp,chk)
			if chk==0 then return e:GetHandler():IsCanRemoveCounter(tp,OC.CT,n,REASON_COST) end
			e:GetHandler():RemoveCounter(tp,OC.CT,n,REASON_COST)
		end
	end
	local function ign(cost,tg,op)
		local e=Effect.CreateEffect(c)
		e:SetDescription(aux.Stringid(id,0))
		e:SetType(EFFECT_TYPE_IGNITION)
		e:SetRange(LOCATION_SZONE)
		e:SetCountLimit(1)
		e:SetCost(cost)
		e:SetTarget(tg)
		e:SetOperation(op)
		c:RegisterEffect(e)
	end
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_O)
	e:SetProperty(EFFECT_FLAG_DELAY)
	e:SetCode(EVENT_DESTROYED)
	e:SetRange(LOCATION_SZONE)
	e:SetCondition(function(e,tp,eg) return eg:IsExists(function(c) return c:IsReason(REASON_BATTLE) and c:IsPreviousControler(tp) and c:IsPreviousSetCard(OC.SET) end,1,nil) end)
	e:SetCost(function(e,tp,eg,ep,ev,re,r,rp,chk)
		local c=e:GetHandler() local n=c:GetCounter(OC.CT)
		if chk==0 then return n>0 and c:IsCanRemoveCounter(tp,OC.CT,n,REASON_COST) end
		e:SetLabel(n)
		c:RemoveCounter(tp,OC.CT,n,REASON_COST)
	end)
	e:SetOperation(function(e,tp) Duel.Damage(1-tp,math.min(e:GetLabel()*200,1000),REASON_EFFECT) end)
	c:RegisterEffect(e)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
