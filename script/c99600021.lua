-- Oathfallen Contract of Pride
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
	OC.field(c,LOCATION_SZONE,EFFECT_UPDATE_ATTACK,LOCATION_MZONE,0,function(e,c) return c:IsSetCard(OC.SET) end,function(e) return e:GetHandler():GetCounter(OC.CT)*100 end)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
