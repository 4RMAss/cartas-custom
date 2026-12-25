-- Red de Inducción Rayonix | RAYX-ES007 | ID 270270007
-- Hecho según la descripción de la carta en EDOPro.
local s,id=GetID()
local SET_RAYONIX=0x7F01
local COUNTER_VOLTAGE=0x1A1
local COUNTER_PARALYSIS=0x1A2
local MAX_VOLTAGE=3
local FLAG_PARALYSIS=id+1   -- marca en el monstruo rival que tenía Contadores de Parálisis

function s.initial_effect(c)
	-- Contadores de Voltaje (máx. 3)
	c:EnableCounterPermit(COUNTER_VOLTAGE)
	c:SetCounterLimit(COUNTER_VOLTAGE,MAX_VOLTAGE)

	-- Activación
	local e0=Effect.CreateEffect(c)
	e0:SetType(EFFECT_TYPE_ACTIVATE)
	e0:SetCode(EVENT_FREE_CHAIN)
	c:RegisterEffect(e0)

	-- Una vez por turno, si un monstruo en el Campo cambia su posición de batalla,
	-- o si se coloca un Contador de Parálisis en un monstruo: +1 Contador de Voltaje (máx. 3)
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e1:SetCode(EVENT_CHANGE_POS)
	e1:SetRange(LOCATION_SZONE)
	e1:SetCondition(s.ctcon)
	e1:SetOperation(s.ctop)
	c:RegisterEffect(e1)
	local e1b=e1:Clone()
	e1b:SetCode(EVENT_ADD_COUNTER+COUNTER_PARALYSIS)
	c:RegisterEffect(e1b)

	-- Solo 1 de los siguientes efectos por turno (los dos comparten el mismo límite: id)
	-- ● Durante tu Main Phase: cambiar la posición de batalla de 1 monstruo "Rayonix" que controles
	local e2=Effect.CreateEffect(c)
	e2:SetDescription(aux.Stringid(id,0))
	e2:SetCategory(CATEGORY_POSITION)
	e2:SetType(EFFECT_TYPE_IGNITION)
	e2:SetRange(LOCATION_SZONE)
	e2:SetProperty(EFFECT_FLAG_CARD_TARGET)
	e2:SetCountLimit(1,id)
	e2:SetTarget(s.postg)
	e2:SetOperation(s.posop)
	c:RegisterEffect(e2)

	-- Anotar qué monstruos rivales tienen Contadores de Parálisis ANTES de que salgan del campo
	-- (al ir al Cementerio pierden sus contadores; por eso fallaba el script original)
	local e3a=Effect.CreateEffect(c)
	e3a:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e3a:SetCode(EVENT_LEAVE_FIELD_P)
	e3a:SetRange(LOCATION_SZONE)
	e3a:SetOperation(s.markleave)
	c:RegisterEffect(e3a)
	local e3b=e3a:Clone()
	e3b:SetCode(EVENT_PRE_DAMAGE_CALCULATE)
	e3b:SetOperation(s.markbattle)
	c:RegisterEffect(e3b)
	local e3c=e3b:Clone()
	e3c:SetCode(EVENT_DAMAGE_CALCULATING)
	c:RegisterEffect(e3c)

	-- ● Si un monstruo de tu adversario con 1 o más Contadores de Parálisis es destruido en batalla
	--   por un monstruo "Rayonix": añade a tu mano 1 monstruo "Rayonix" de Nivel 4 o menor de tu Cementerio
	local e3=Effect.CreateEffect(c)
	e3:SetDescription(aux.Stringid(id,1))
	e3:SetCategory(CATEGORY_TOHAND)
	e3:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_F)
	e3:SetProperty(EFFECT_FLAG_DELAY)
	e3:SetCode(EVENT_BATTLE_DESTROYED)
	e3:SetRange(LOCATION_SZONE)
	e3:SetCountLimit(1,id)
	e3:SetCondition(s.thcon)
	e3:SetTarget(s.thtg)
	e3:SetOperation(s.thop)
	c:RegisterEffect(e3)

	-- ● Si esta carta fuera a ser destruida, puedes retirar 1 Contador de Voltaje de esta carta en su lugar
	--   (independiente del límite de uso de los otros efectos)
	local e4=Effect.CreateEffect(c)
	e4:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
	e4:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
	e4:SetCode(EFFECT_DESTROY_REPLACE)
	e4:SetRange(LOCATION_SZONE)
	e4:SetTarget(s.reptg)
	c:RegisterEffect(e4)
end

-- Contadores de Voltaje (una vez por turno)
function s.ctcon(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	return c:GetFlagEffect(id)==0 and c:GetCounter(COUNTER_VOLTAGE)<MAX_VOLTAGE
		and eg and eg:IsExists(Card.IsLocation,1,nil,LOCATION_MZONE)
end
function s.ctop(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	if c:IsFaceup() and c:GetFlagEffect(id)==0 and c:GetCounter(COUNTER_VOLTAGE)<MAX_VOLTAGE then
		c:AddCounter(COUNTER_VOLTAGE,1)
		c:RegisterFlagEffect(id,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END,0,1)
	end
end

-- ● Cambio de posición
function s.postfilter(c)
	return c:IsFaceup() and c:IsSetCard(SET_RAYONIX) and c:IsCanChangePosition()
end
function s.postg(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
	if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(tp) and s.postfilter(chkc) end
	if chk==0 then return Duel.IsExistingTarget(s.postfilter,tp,LOCATION_MZONE,0,1,nil) end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_POSCHANGE)
	local g=Duel.SelectTarget(tp,s.postfilter,tp,LOCATION_MZONE,0,1,1,nil)
	Duel.SetOperationInfo(0,CATEGORY_POSITION,g,1,0,0)
end
function s.posop(e,tp,eg,ep,ev,re,r,rp)
	local tc=Duel.GetFirstTarget()
	if tc and tc:IsRelateToEffect(e) and tc:IsFaceup() and tc:IsCanChangePosition() then
		Duel.ChangePosition(tc,POS_FACEUP_DEFENSE,POS_FACEUP_DEFENSE,POS_FACEUP_ATTACK,POS_FACEUP_ATTACK)
	end
end

-- Marcas de Parálisis (la marca sigue en la carta aunque vaya al Cementerio;
-- se borra si vuelve al campo o al final del turno)
local function mark(tc,tp)
	if tc and tc:IsLocation(LOCATION_MZONE) and tc:IsControler(1-tp) and tc:GetCounter(COUNTER_PARALYSIS)>0
		and tc:GetFlagEffect(FLAG_PARALYSIS)==0 then
		tc:RegisterFlagEffect(FLAG_PARALYSIS,RESET_EVENT+RESET_TOFIELD+RESET_PHASE+PHASE_END,0,1)
	end
end
function s.markleave(e,tp,eg,ep,ev,re,r,rp)
	if not eg then return end
	for tc in aux.Next(eg) do mark(tc,tp) end
end
function s.markbattle(e,tp,eg,ep,ev,re,r,rp)
	mark(Duel.GetAttacker(),tp)
	mark(Duel.GetAttackTarget(),tp)
end

-- ● Recuperar del Cementerio
function s.bdfilter(c,tp)
	local rc=c:GetReasonCard()
	return c:IsPreviousControler(1-tp) and c:IsReason(REASON_BATTLE) and c:GetFlagEffect(FLAG_PARALYSIS)>0
		and rc and rc:IsSetCard(SET_RAYONIX)
end
function s.thcon(e,tp,eg,ep,ev,re,r,rp)
	return eg and eg:IsExists(s.bdfilter,1,nil,tp)
end
function s.thfilter(c)
	return c:IsType(TYPE_MONSTER) and c:IsSetCard(SET_RAYONIX) and c:IsLevelBelow(4) and c:IsAbleToHand()
end
function s.thtg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return true end
	Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_GRAVE)
end
function s.thop(e,tp,eg,ep,ev,re,r,rp)
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND)
	local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(s.thfilter),tp,LOCATION_GRAVE,0,1,1,nil)
	if #g>0 then
		Duel.SendtoHand(g,nil,REASON_EFFECT)
		Duel.ConfirmCards(1-tp,g)
	end
end

-- ● Protección: retira 1 Contador de Voltaje de esta carta en lugar de ser destruida
function s.reptg(e,tp,eg,ep,ev,re,r,rp,chk)
	local c=e:GetHandler()
	if chk==0 then
		return not c:IsReason(REASON_REPLACE) and c:IsCanRemoveCounter(tp,COUNTER_VOLTAGE,1,REASON_EFFECT)
	end
	if Duel.SelectEffectYesNo(tp,c,96) then
		c:RemoveCounter(tp,COUNTER_VOLTAGE,1,REASON_EFFECT+REASON_REPLACE)
		return true
	end
	return false
end
