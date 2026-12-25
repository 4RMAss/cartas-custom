-- Fénix Tormenta Rayonix
local s,id=GetID()
local SET=0x7F01
local V=0x1A1
local P=0x1A2
function s.initial_effect(c)
	c:EnableReviveLimit()
	--1 Fusión "Rayonix" + 1 monstruo "Rayonix"
	Fusion.AddProcMix(c,true,true,s.matfilter,aux.FilterBoolFunctionEx(Card.IsSetCard,SET))
	--Permite Contadores de Parálisis en monstruos boca arriba
	local ep=Effect.CreateEffect(c)
	ep:SetType(EFFECT_TYPE_FIELD)
	ep:SetCode(EFFECT_COUNTER_PERMIT+P)
	ep:SetRange(LOCATION_MZONE)
	ep:SetTargetRange(LOCATION_MZONE,LOCATION_MZONE)
	ep:SetValue(LOCATION_MZONE)
	ep:SetTarget(function(e,tc) return tc:IsFaceup() end)
	c:RegisterEffect(ep)
	--Al ser Invocada por Fusión: paralizar a todos los monstruos rivales
	local e1=Effect.CreateEffect(c)
	e1:SetDescription(aux.Stringid(id,0))
	e1:SetCategory(CATEGORY_COUNTER)
	e1:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O)
	e1:SetProperty(EFFECT_FLAG_DELAY)
	e1:SetCode(EVENT_SPSUMMON_SUCCESS)
	e1:SetCountLimit(1,id)
	e1:SetCondition(s.pcon)
	e1:SetTarget(s.ptg)
	e1:SetOperation(s.pop)
	c:RegisterEffect(e1)
	--Efecto Rápido: negar 1 monstruo paralizado
	local e2=Effect.CreateEffect(c)
	e2:SetDescription(aux.Stringid(id,1))
	e2:SetCategory(CATEGORY_DISABLE)
	e2:SetType(EFFECT_TYPE_QUICK_O)
	e2:SetProperty(EFFECT_FLAG_CARD_TARGET)
	e2:SetCode(EVENT_FREE_CHAIN)
	e2:SetRange(LOCATION_MZONE)
	e2:SetCountLimit(1,{id,1})
	e2:SetCost(s.ncost)
	e2:SetTarget(s.ntg)
	e2:SetOperation(s.nop)
	c:RegisterEffect(e2)
end
s.listed_series={SET}
s.material_setcode=SET
function s.matfilter(c,fc,sumtype,tp)
	return c:IsSetCard(SET,fc,sumtype,tp) and c:IsType(TYPE_FUSION,fc,sumtype,tp)
end
function s.pcon(e,tp,eg,ep,ev,re,r,rp)
	return e:GetHandler():IsSummonType(SUMMON_TYPE_FUSION)
end
function s.pfilter(c)
	return c:IsFaceup() and c:IsCanAddCounter(P,1)
end
function s.ptg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(s.pfilter,tp,0,LOCATION_MZONE,1,nil) end
	Duel.SetOperationInfo(0,CATEGORY_COUNTER,nil,1,0,P)
end
function s.pop(e,tp,eg,ep,ev,re,r,rp)
	local g=Duel.GetMatchingGroup(s.pfilter,tp,0,LOCATION_MZONE,nil)
	for tc in g:Iter() do tc:AddCounter(P,1) end
end
function s.ncost(e,tp,eg,ep,ev,re,r,rp,chk)
	local g=Duel.GetMatchingGroup(function(c) return c:IsFaceup() and c:IsCode(270270001,270270007,270270034) end,tp,LOCATION_ONFIELD,0,nil)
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
function s.nfilter(c)
	return c:IsFaceup() and c:GetCounter(P)>0 and c:IsType(TYPE_EFFECT) and not c:IsDisabled()
end
function s.ntg(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
	if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and s.nfilter(chkc) end
	if chk==0 then return Duel.IsExistingTarget(s.nfilter,tp,0,LOCATION_MZONE,1,nil) end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
	local g=Duel.SelectTarget(tp,s.nfilter,tp,0,LOCATION_MZONE,1,1,nil)
	Duel.SetOperationInfo(0,CATEGORY_DISABLE,g,1,0,0)
end
function s.nop(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	local tc=Duel.GetFirstTarget()
	if not (tc and tc:IsRelateToEffect(e) and tc:IsFaceup()) then return end
	Duel.NegateRelatedChain(tc,RESET_TURN_SET)
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_SINGLE)
	e1:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
	e1:SetCode(EFFECT_DISABLE)
	e1:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END)
	tc:RegisterEffect(e1)
	local e2=e1:Clone()
	e2:SetCode(EFFECT_DISABLE_EFFECT)
	e2:SetValue(RESET_TURN_SET)
	tc:RegisterEffect(e2)
end
