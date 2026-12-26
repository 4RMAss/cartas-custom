-- (ID 270270026) - Debe ser Mágica Rápida en el .cdb
local s,id=GetID()
local SET=0x7F01
local V=0x1A1

local function voltage(tp)
	local n=0
	local g=Duel.GetMatchingGroup(function(c) return c:IsFaceup() and (c:IsCode(270270001,270270007,270270034)) end,tp,LOCATION_ONFIELD,0,nil)
	for tc in aux.Next(g) do n=n+tc:GetCounter(V) end
	return n
end

local function removev(tp,n)
	if voltage(tp)<n then return false end
	local g=Duel.GetMatchingGroup(function(c) return c:IsFaceup() and (c:IsCode(270270001,270270007,270270034)) end,tp,LOCATION_ONFIELD,0,nil)
	for tc in aux.Next(g) do
		local k=math.min(n,tc:GetCounter(V))
		if k>0 then
			tc:RemoveCounter(tp,V,k,REASON_COST)
			n=n-k
		end
		if n==0 then return true end
	end
	return false
end

function s.initial_effect(c)
	local e1=Effect.CreateEffect(c)
	e1:SetCategory(CATEGORY_POSITION)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_FREE_CHAIN)
	e1:SetProperty(EFFECT_FLAG_CARD_TARGET)
	e1:SetHintTiming(0,TIMINGS_CHECK_MONSTER+TIMING_BATTLE_START)
	e1:SetTarget(s.tg)
	e1:SetOperation(s.op)
	c:RegisterEffect(e1)
end
s.listed_series={SET}
s.listed_names={270270001}

function s.filter(c)
	return c:IsFaceup() and c:IsSetCard(SET)
end

function s.tg(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
	if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(tp) and s.filter(chkc) end
	if chk==0 then return Duel.IsExistingTarget(s.filter,tp,LOCATION_MZONE,0,1,nil) end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
	Duel.SelectTarget(tp,s.filter,tp,LOCATION_MZONE,0,1,1,nil)
end

function s.op(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	local tc=Duel.GetFirstTarget()
	if not (tc and tc:IsRelateToEffect(e) and tc:IsFaceup()) then return end

	-- No puede ser destruido por efectos de cartas del adversario
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_SINGLE)
	e1:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
	e1:SetCode(EFFECT_INDESTRUCTABLE_EFFECT)
	e1:SetValue(function(_,re,rp) return rp~=tp end)
	e1:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END)
	tc:RegisterEffect(e1)

	-- Cambio de posicion opcional
	if tc:IsCanChangePosition() and Duel.SelectYesNo(tp,aux.Stringid(id,1)) then
		Duel.ChangePosition(tc,POS_FACEUP_DEFENSE,POS_FACEUP_DEFENSE,POS_FACEUP_ATTACK,POS_FACEUP_ATTACK)
	end

	-- Con "Subestación Rayonix": retirar 1 Voltaje para protegerlo tambien en batalla
	local sub=Duel.IsExistingMatchingCard(aux.FaceupFilter(Card.IsCode,270270001),tp,LOCATION_ONFIELD,0,1,nil)
	if sub and voltage(tp)>0 and Duel.SelectYesNo(tp,aux.Stringid(id,0)) and removev(tp,1) then
		local e2=Effect.CreateEffect(c)
		e2:SetType(EFFECT_TYPE_SINGLE)
		e2:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
		e2:SetCode(EFFECT_INDESTRUCTABLE_BATTLE)
		e2:SetValue(1)
		e2:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END)
		tc:RegisterEffect(e2)
	end
end
