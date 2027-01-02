-- Testamentum Sansón, Fuerza Restaurada
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	Xyz.AddProcedure(c,aux.FilterBoolFunctionEx(Card.IsSetCard,R.SET),6,2)
	c:EnableReviveLimit()
	local a=R.eff(c,id,0,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_BATTLE_START,nil,CATEGORY_DESTROY,function(e)
		local c=e:GetHandler() local bc=c:GetBattleTarget()
		return bc and bc:IsFaceup() and bc:GetAttack()>c:GetAttack()
	end,R.detach(1),function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return true end
		Duel.SetOperationInfo(0,CATEGORY_DESTROY,e:GetHandler():GetBattleTarget(),1,0,0)
	end,function(e)
		local bc=e:GetHandler():GetBattleTarget()
		if bc and bc:IsRelateToBattle() then Duel.Destroy(bc,REASON_EFFECT) end
	end)
	a:SetCountLimit(1,{id,0})
	c:RegisterEffect(a)
	local b=R.eff(c,id,1,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_DESTROYED,nil,CATEGORY_DESTROY,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(aux.TRUE,tp,0,LOCATION_ONFIELD,1,nil) end
		Duel.SetOperationInfo(0,CATEGORY_DESTROY,nil,1,1-tp,LOCATION_ONFIELD)
	end,function(e,tp)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
		Duel.Destroy(Duel.SelectMatchingCard(tp,aux.TRUE,tp,0,LOCATION_ONFIELD,1,1,nil),REASON_EFFECT)
	end,EFFECT_FLAG_DELAY)
	b:SetCountLimit(1,{id,1})
	c:RegisterEffect(b)
end
s.listed_series={0x7b2}
