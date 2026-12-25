-- Cangurís de Choque Rayonix | ES018
local s,id=GetID()
local CP=0x1A2

function s.initial_effect(c)
	-- Rayonix: habilita Contadores de Parálisis en monstruos boca arriba de ambos lados.
	local ep=Effect.CreateEffect(c)
	ep:SetType(EFFECT_TYPE_FIELD)
	ep:SetCode(EFFECT_COUNTER_PERMIT+CP)
	ep:SetRange(LOCATION_MZONE)
	ep:SetTargetRange(LOCATION_MZONE,LOCATION_MZONE)
	ep:SetTarget(function(e,tc) return tc:IsFaceup() end)
	c:RegisterEffect(ep)

	-- Al ser Invocado de Normal: se pone en Defensa
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O)
	e1:SetCode(EVENT_SUMMON_SUCCESS)
	e1:SetCountLimit(1,id)
	e1:SetOperation(s.posop)
	c:RegisterEffect(e1)

	-- Ignition: cambia su posición y pone 1 Contador de Parálisis a un monstruo del oponente
	local e2=Effect.CreateEffect(c)
	e2:SetCategory(CATEGORY_POSITION+CATEGORY_COUNTER)
	e2:SetType(EFFECT_TYPE_IGNITION)
	e2:SetRange(LOCATION_MZONE)
	e2:SetProperty(EFFECT_FLAG_CARD_TARGET)
	e2:SetCountLimit(1,{id,1})
	e2:SetTarget(s.ptg)
	e2:SetOperation(s.pop)
	c:RegisterEffect(e2)

	-- Si es destruido en batalla: destruye al monstruo que lo destruyó y hace 500 de daño
	local e3=Effect.CreateEffect(c)
	e3:SetCategory(CATEGORY_DESTROY+CATEGORY_DAMAGE)
	e3:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O)
	e3:SetCode(EVENT_BATTLE_DESTROYED)
	e3:SetCondition(s.descon)
	e3:SetTarget(s.destg)
	e3:SetOperation(s.desop)
	c:RegisterEffect(e3)
end

function s.posop(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	if c:IsFaceup() and c:IsCanChangePosition() then
		Duel.ChangePosition(c,POS_FACEUP_DEFENSE)
	end
end

function s.pf(c)
	return c:IsFaceup()
end

function s.ptg(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
	local c=e:GetHandler()
	if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and s.pf(chkc) end
	if chk==0 then
		return c:IsCanChangePosition() and Duel.IsExistingTarget(s.pf,tp,0,LOCATION_MZONE,1,nil)
	end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
	Duel.SelectTarget(tp,s.pf,tp,0,LOCATION_MZONE,1,1,nil)
end

function s.pop(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	local tc=Duel.GetFirstTarget()

	-- Cambia la posición de este monstruo
	if c:IsFaceup() and c:IsCanChangePosition() then
		local newpos = c:IsAttackPos() and POS_FACEUP_DEFENSE or POS_FACEUP_ATTACK
		Duel.ChangePosition(c,newpos)
	end

	-- Pone 1 Contador de Parálisis (mismo método que el Field)
	if tc and tc:IsRelateToEffect(e) and tc:IsFaceup() then
		tc:EnableCounterPermit(CP,LOCATION_MZONE)
		tc:AddCounter(CP,1)
	end
end

function s.descon(e,tp,eg,ep,ev,re,r,rp)
	return e:GetHandler():IsReason(REASON_BATTLE)
end

function s.destg(e,tp,eg,ep,ev,re,r,rp,chk)
	local bc=e:GetHandler():GetBattleTarget()
	if chk==0 then return bc and bc:IsDestructable() end
	Duel.SetOperationInfo(0,CATEGORY_DESTROY,bc,1,0,0)
	Duel.SetOperationInfo(0,CATEGORY_DAMAGE,nil,0,1-tp,500)
end

function s.desop(e,tp,eg,ep,ev,re,r,rp)
	local bc=e:GetHandler():GetBattleTarget()
	if bc and Duel.Destroy(bc,REASON_EFFECT)>0 then
		Duel.Damage(1-tp,500,REASON_EFFECT)
	end
end
