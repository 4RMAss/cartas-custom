-- Erizo Aislante Rayonix
local s,id=GetID()
local SET=0x7F01
local V=0x1A1
local SUB=270270001
function s.initial_effect(c)
	--Descartar: proteger las cartas "Rayonix" este turno
	local e1=Effect.CreateEffect(c)
	e1:SetDescription(aux.Stringid(id,0))
	e1:SetType(EFFECT_TYPE_QUICK_O)
	e1:SetCode(EVENT_CHAINING)
	e1:SetRange(LOCATION_HAND)
	e1:SetCountLimit(1,id)
	e1:SetCondition(s.pcon)
	e1:SetCost(s.pcost)
	e1:SetOperation(s.pop)
	c:RegisterEffect(e1)
	--Recuperar del Cementerio
	local e2=Effect.CreateEffect(c)
	e2:SetDescription(aux.Stringid(id,1))
	e2:SetCategory(CATEGORY_TOHAND)
	e2:SetType(EFFECT_TYPE_IGNITION)
	e2:SetRange(LOCATION_GRAVE)
	e2:SetCountLimit(1,id)
	e2:SetCondition(s.thcon)
	e2:SetCost(s.thcost)
	e2:SetTarget(s.thtg)
	e2:SetOperation(s.thop)
	c:RegisterEffect(e2)
end
s.listed_names={SUB}
s.listed_series={SET}
function s.rayfilter(c)
	return c:IsFaceup() and c:IsSetCard(SET)
end
function s.pcon(e,tp,eg,ep,ev,re,r,rp)
	return rp==1-tp and Duel.IsExistingMatchingCard(s.rayfilter,tp,LOCATION_ONFIELD,0,1,nil)
end
function s.pcost(e,tp,eg,ep,ev,re,r,rp,chk)
	local c=e:GetHandler()
	if chk==0 then return c:IsDiscardable() end
	Duel.SendtoGrave(c,REASON_COST+REASON_DISCARD)
end
function s.pop(e,tp,eg,ep,ev,re,r,rp)
	local e1=Effect.CreateEffect(e:GetHandler())
	e1:SetType(EFFECT_TYPE_FIELD)
	e1:SetCode(EFFECT_INDESTRUCTABLE_EFFECT)
	e1:SetTargetRange(LOCATION_ONFIELD,0)
	e1:SetTarget(aux.TargetBoolFunction(Card.IsSetCard,SET))
	e1:SetValue(1)
	e1:SetReset(RESET_PHASE+PHASE_END)
	Duel.RegisterEffect(e1,tp)
end
function s.thcon(e,tp,eg,ep,ev,re,r,rp)
	return Duel.IsExistingMatchingCard(aux.FaceupFilter(Card.IsCode,SUB),tp,LOCATION_ONFIELD,0,1,nil)
end
local function vholders(tp)
	return Duel.GetMatchingGroup(function(c) return c:IsFaceup() and c:IsCode(SUB,270270007,270270034) end,tp,LOCATION_ONFIELD,0,nil)
end
function s.thcost(e,tp,eg,ep,ev,re,r,rp,chk)
	local g=vholders(tp)
	if chk==0 then
		local total=0
		for tc in g:Iter() do total=total+tc:GetCounter(V) end
		return total>=2
	end
	local n=2
	for tc in g:Iter() do
		local k=math.min(n,tc:GetCounter(V))
		if k>0 then
			tc:RemoveCounter(tp,V,k,REASON_COST)
			n=n-k
		end
		if n==0 then break end
	end
end
function s.thtg(e,tp,eg,ep,ev,re,r,rp,chk)
	local c=e:GetHandler()
	if chk==0 then return c:IsAbleToHand() end
	Duel.SetOperationInfo(0,CATEGORY_TOHAND,c,1,0,0)
end
function s.thop(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	if c:IsRelateToEffect(e) then Duel.SendtoHand(c,nil,REASON_EFFECT) end
end
