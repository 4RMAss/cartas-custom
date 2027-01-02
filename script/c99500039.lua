-- Seraph Choir Chains
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.act(c,EVENT_ATTACK_ANNOUNCE,function(e,tp) return Duel.GetAttacker():IsControler(1-tp) end,
	function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.GetAttacker():IsOnField() end
		Duel.SetTargetCard(Duel.GetAttacker())
	end,function(e)
		local c=e:GetHandler() local tc=Duel.GetFirstTarget()
		if c:IsRelateToEffect(e) and tc and tc:IsRelateToEffect(e) then c:SetCardTarget(tc) Duel.NegateAttack() end
	end)
	local tg=function(e,c) return e:GetHandler():IsHasCardTarget(c) end
	for _,v in ipairs({EFFECT_CANNOT_ATTACK,EFFECT_CANNOT_CHANGE_POSITION,EFFECT_DISABLE,EFFECT_DISABLE_EFFECT}) do
		SC.field(c,LOCATION_SZONE,v,LOCATION_MZONE,LOCATION_MZONE,tg)
	end
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e:SetCode(EVENT_LEAVE_FIELD)
	e:SetRange(LOCATION_SZONE)
	e:SetCondition(function(e,tp,eg) local t=e:GetHandler():GetFirstCardTarget() return t and eg:IsContains(t) end)
	e:SetOperation(function(e) Duel.Destroy(e:GetHandler(),REASON_EFFECT) end)
	c:RegisterEffect(e)
	SC.flush()
end
s.listed_series={SC.SET}
