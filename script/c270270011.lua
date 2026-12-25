-- Resorte Estatico Rayonix | RAYX-ES011
local s,id=GetID()
local SET=0x7F01
local SUB=270270001
local CP=0x1A2

function s.initial_effect(c)
	-- Permite Contadores de Parálisis en monstruos boca arriba (ambos lados)
	local ep=Effect.CreateEffect(c)
	ep:SetType(EFFECT_TYPE_FIELD)
	ep:SetCode(EFFECT_COUNTER_PERMIT+CP)
	ep:SetRange(LOCATION_MZONE)
	ep:SetTargetRange(LOCATION_MZONE,LOCATION_MZONE)
	ep:SetTarget(function(e,tc) return tc:IsFaceup() end)
	c:RegisterEffect(ep)

	-- Cuando el oponente declara ataque
	local e1=Effect.CreateEffect(c)
	e1:SetCategory(CATEGORY_POSITION+CATEGORY_COUNTER)
	e1:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_O)
	e1:SetCode(EVENT_ATTACK_ANNOUNCE)
	e1:SetRange(LOCATION_MZONE)
	e1:SetProperty(EFFECT_FLAG_CARD_TARGET)
	e1:SetCountLimit(1,id)
	e1:SetCondition(s.con)
	e1:SetTarget(s.tg)
	e1:SetOperation(s.op)
	c:RegisterEffect(e1)
end

function s.con(e,tp,eg,ep,ev,re,r,rp)
	local a=Duel.GetAttacker()
	return a and a:IsControler(1-tp)
end

function s.filter(c)
	return c:IsFaceup() and c:IsSetCard(SET) and c:IsCanChangePosition()
end

function s.tg(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
	if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(tp) and s.filter(chkc) end
	if chk==0 then return Duel.IsExistingTarget(s.filter,tp,LOCATION_MZONE,0,1,nil) end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_POSCHANGE)
	Duel.SelectTarget(tp,s.filter,tp,LOCATION_MZONE,0,1,1,nil)
end

function s.op(e,tp,eg,ep,ev,re,r,rp)
	local tc=Duel.GetFirstTarget()
	local atk=Duel.GetAttacker()

	if not tc or not tc:IsRelateToEffect(e) or not tc:IsFaceup() then return end

	-- Cambio de posición
	local newpos = tc:IsAttackPos() and POS_FACEUP_DEFENSE or POS_FACEUP_ATTACK
	Duel.ChangePosition(tc,newpos)

	-- Contador de Parálisis solo si el Field está activo
	-- Usa el mismo método que el Field Spell (EnableCounterPermit + AddCounter)
	local sc=Duel.GetFieldCard(tp,LOCATION_FZONE,0)
	if sc and sc:IsFaceup() and sc:IsCode(SUB) and atk and atk:IsFaceup() then
		atk:EnableCounterPermit(CP,LOCATION_MZONE)
		atk:AddCounter(CP,1)
	end
end
