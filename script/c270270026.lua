-- (ID 270270026) - Debe ser Mágica Rápida en el .cdb
local s,id=GetID()
local SET=0x7F01
local V=0x1A1
local P=0x1A2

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
	e1:SetTarget(s.tg)
	e1:SetOperation(s.op)
	c:RegisterEffect(e1)
end

function s.filter(c)
	return c:IsFaceup() and c:IsSetCard(SET)
end

function s.tg(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
	if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(tp) and s.filter(chkc) end
	if chk==0 then return Duel.IsExistingTarget(s.filter,tp,LOCATION_MZONE,0,1,nil) end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
	Duel.SelectTarget(tp,s.filter,tp,LOCATION_MZONE,0,1,1,nil)
end

function s.protect(tc)
	local e=Effect.CreateEffect(tc)
	e:SetType(EFFECT_TYPE_SINGLE)
	e:SetCode(EFFECT_INDESTRUCTABLE_EFFECT)
	e:SetValue(function(e,re) return re:GetOwnerPlayer()~=e:GetHandlerPlayer() end)
	e:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END)
	tc:RegisterEffect(e)
end

function s.op(e,tp,eg,ep,ev,re,r,rp)
	local tc=Duel.GetFirstTarget()
	if not (tc and tc:IsRelateToEffect(e) and tc:IsFaceup()) then return end

	-- Protege al monstruo objetivo (siempre)
	s.protect(tc)

	-- Cambio de posición OPCIONAL
	if tc:IsCanChangePosition() and Duel.SelectYesNo(tp,aux.Stringid(id,0)) then
		local newpos = tc:IsAttackPos() and POS_FACEUP_DEFENSE or POS_FACEUP_ATTACK
		Duel.ChangePosition(tc,newpos)
	end

	-- Opcional: gasta 1 Voltage y afecta a otro Rayonix
	if voltage(tp)>0 and Duel.SelectYesNo(tp,aux.Stringid(id,1)) and removev(tp,1) then
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
		local g=Duel.SelectMatchingCard(tp,s.filter,tp,LOCATION_MZONE,0,1,1,tc)
		local tc2=g:GetFirst()
		if tc2 then
			s.protect(tc2)
			-- También opcional el cambio de posición del segundo
			if tc2:IsCanChangePosition() and Duel.SelectYesNo(tp,aux.Stringid(id,0)) then
				local newpos2 = tc2:IsAttackPos() and POS_FACEUP_DEFENSE or POS_FACEUP_ATTACK
				Duel.ChangePosition(tc2,newpos2)
			end
		end
	end
end
