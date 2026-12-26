-- Rayonix Omega, Soberano de la Tormenta
local s,id=GetID()
local V=0x1A1
local SUB=270270001
local VORTICE,CHISPA,AGUACO=270270002,270270003,270270004
function s.initial_effect(c)
	c:EnableReviveLimit()
	--Aguaco + Vórtice + Chispa
	Fusion.AddProcMix(c,true,true,AGUACO,VORTICE,CHISPA)
	--Daño de penetración
	local e0=Effect.CreateEffect(c)
	e0:SetType(EFFECT_TYPE_SINGLE)
	e0:SetCode(EFFECT_PIERCE)
	c:RegisterEffect(e0)
	--Al ser Invocada por Fusión: hasta 2 Voltaje
	local e1=Effect.CreateEffect(c)
	e1:SetDescription(aux.Stringid(id,0))
	e1:SetCategory(CATEGORY_COUNTER)
	e1:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O)
	e1:SetProperty(EFFECT_FLAG_DELAY)
	e1:SetCode(EVENT_SPSUMMON_SUCCESS)
	e1:SetCondition(s.vcon)
	e1:SetTarget(s.vtg)
	e1:SetOperation(s.vop)
	c:RegisterEffect(e1)
	--Efecto Rápido: retirar 2 Voltaje; negar y destruir
	local e2=Effect.CreateEffect(c)
	e2:SetDescription(aux.Stringid(id,1))
	e2:SetCategory(CATEGORY_NEGATE+CATEGORY_DESTROY)
	e2:SetType(EFFECT_TYPE_QUICK_O)
	e2:SetProperty(EFFECT_FLAG_DAMAGE_STEP+EFFECT_FLAG_DAMAGE_CAL)
	e2:SetCode(EVENT_CHAINING)
	e2:SetRange(LOCATION_MZONE)
	e2:SetCountLimit(1,id)
	e2:SetCondition(s.ncon)
	e2:SetCost(s.ncost)
	e2:SetTarget(s.ntg)
	e2:SetOperation(s.nop)
	c:RegisterEffect(e2)
	--Si sale del Campo: recuperar un material
	local e3=Effect.CreateEffect(c)
	e3:SetDescription(aux.Stringid(id,2))
	e3:SetCategory(CATEGORY_SPECIAL_SUMMON)
	e3:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O)
	e3:SetProperty(EFFECT_FLAG_DELAY+EFFECT_FLAG_DAMAGE_STEP)
	e3:SetCode(EVENT_LEAVE_FIELD)
	e3:SetCondition(s.spcon)
	e3:SetTarget(s.sptg)
	e3:SetOperation(s.spop)
	c:RegisterEffect(e3)
end
s.listed_names={AGUACO,VORTICE,CHISPA,SUB}
s.material_setcode=0x7F01
local function holders(tp)
	return Duel.GetMatchingGroup(function(c) return c:IsFaceup() and c:IsCode(SUB,270270007,270270034) end,tp,LOCATION_ONFIELD,0,nil)
end
function s.room(c)
	local mx=c:IsCode(SUB) and 5 or 3
	return c:GetCounter(V)<mx and c:IsCanAddCounter(V,1)
end
function s.vcon(e,tp,eg,ep,ev,re,r,rp)
	return e:GetHandler():IsSummonType(SUMMON_TYPE_FUSION)
end
function s.vtg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return holders(tp):IsExists(s.room,1,nil) end
	Duel.SetOperationInfo(0,CATEGORY_COUNTER,nil,2,0,V)
end
function s.vop(e,tp,eg,ep,ev,re,r,rp)
	for i=1,2 do
		local tc=holders(tp):Filter(s.room,nil):GetFirst()
		if tc then tc:AddCounter(V,1) end
	end
end
function s.ncon(e,tp,eg,ep,ev,re,r,rp)
	return rp==1-tp and not e:GetHandler():IsStatus(STATUS_BATTLE_DESTROYED) and Duel.IsChainNegatable(ev)
end
function s.ncost(e,tp,eg,ep,ev,re,r,rp,chk)
	local g=holders(tp)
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
function s.ntg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return true end
	Duel.SetOperationInfo(0,CATEGORY_NEGATE,eg,1,0,0)
	local rc=re:GetHandler()
	if rc:IsDestructable() and rc:IsRelateToEffect(re) then
		Duel.SetOperationInfo(0,CATEGORY_DESTROY,eg,1,0,0)
	end
end
function s.nop(e,tp,eg,ep,ev,re,r,rp)
	if Duel.NegateActivation(ev) and re:GetHandler():IsRelateToEffect(re) then
		Duel.Destroy(eg,REASON_EFFECT)
	end
end
function s.spcon(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	return c:IsPreviousControler(tp) and c:IsPreviousPosition(POS_FACEUP)
		and (c:IsReason(REASON_BATTLE) or (c:IsReason(REASON_EFFECT) and c:GetReasonPlayer()==1-tp))
end
function s.spfilter(c,e,tp)
	return c:IsCode(AGUACO,VORTICE,CHISPA) and c:IsCanBeSpecialSummoned(e,0,tp,false,false)
end
function s.sptg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0
		and Duel.IsExistingMatchingCard(s.spfilter,tp,LOCATION_GRAVE,0,1,nil,e,tp) end
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_GRAVE)
end
function s.spop(e,tp,eg,ep,ev,re,r,rp)
	if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
	local g=Duel.SelectMatchingCard(tp,s.spfilter,tp,LOCATION_GRAVE,0,1,1,nil,e,tp)
	if #g>0 then Duel.SpecialSummon(g,0,tp,tp,false,false,POS_FACEUP) end
end
