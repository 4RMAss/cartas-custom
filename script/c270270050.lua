-- Arranque de Emergencia Rayonix
local s,id=GetID()
local V=0x1A1
local SUB=270270001
function s.initial_effect(c)
	local e1=Effect.CreateEffect(c)
	e1:SetCategory(CATEGORY_TOHAND+CATEGORY_SEARCH+CATEGORY_COUNTER)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_FREE_CHAIN)
	e1:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH)
	e1:SetTarget(s.tg)
	e1:SetOperation(s.op)
	c:RegisterEffect(e1)
end
s.listed_names={SUB}
local function hassub(tp)
	return Duel.IsExistingMatchingCard(aux.FaceupFilter(Card.IsCode,SUB),tp,LOCATION_ONFIELD,0,1,nil)
end
function s.thfilter(c)
	return c:IsCode(SUB) and c:IsAbleToHand()
end
function s.room(c)
	if not (c:IsFaceup() and c:IsCode(SUB,270270007,270270034)) then return false end
	local mx=c:IsCode(SUB) and 5 or 3
	return c:GetCounter(V)<mx and c:IsCanAddCounter(V,1)
end
function s.tg(e,tp,eg,ep,ev,re,r,rp,chk)
	local sub=hassub(tp)
	if chk==0 then
		if sub then return Duel.IsExistingMatchingCard(s.room,tp,LOCATION_ONFIELD,0,1,nil) end
		return Duel.IsExistingMatchingCard(s.thfilter,tp,LOCATION_DECK+LOCATION_GRAVE,0,1,nil)
	end
	if sub then
		Duel.SetOperationInfo(0,CATEGORY_COUNTER,nil,2,0,V)
	else
		Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_DECK+LOCATION_GRAVE)
	end
end
function s.op(e,tp,eg,ep,ev,re,r,rp)
	if hassub(tp) then
		for i=1,2 do
			local tc=Duel.GetFirstMatchingCard(s.room,tp,LOCATION_ONFIELD,0,nil)
			if tc then tc:AddCounter(V,1) end
		end
	else
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND)
		local g=Duel.SelectMatchingCard(tp,s.thfilter,tp,LOCATION_DECK+LOCATION_GRAVE,0,1,1,nil)
		if #g>0 then
			Duel.SendtoHand(g,nil,REASON_EFFECT)
			Duel.ConfirmCards(1-tp,g)
		end
	end
end
