-- Evolución Acelerada Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	R.synchro(c,true)
	R.onsyn(c,id,0,1,CATEGORY_DRAW,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsPlayerCanDraw(tp,1) end end,function(e,tp) Duel.Draw(tp,1,REASON_EFFECT) end)
	local p=R.eff(c,id,nil,EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS,EFFECT_DESTROY_REPLACE,LOCATION_MZONE,nil,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		local h=e:GetHandler()
		if chk==0 then return h:IsReason(REASON_EFFECT) and not h:IsReason(REASON_REPLACE) and Duel.IsCanRemoveCounter(tp,1,0,R.CT,1,REASON_EFFECT) end
		return Duel.SelectEffectYesNo(tp,h,96)
	end,function(e,tp) Duel.RemoveCounter(tp,1,0,R.CT,1,REASON_EFFECT) end,EFFECT_FLAG_SINGLE_RANGE)
	p:SetCountLimit(1)
	c:RegisterEffect(p)
	local q=R.eff(c,id,1,EFFECT_TYPE_QUICK_O,EVENT_ATTACK_ANNOUNCE,LOCATION_MZONE,CATEGORY_REMOVE,function(e,tp) return Duel.GetAttacker():IsControler(1-tp) end,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return e:GetHandler():IsAbleToRemove() end
		Duel.SetOperationInfo(0,CATEGORY_REMOVE,e:GetHandler(),1,0,0)
	end,function(e,tp)
		local h=e:GetHandler()
		if not h:IsRelateToEffect(e) then return end
		Duel.NegateAttack()
		R.banish(h,h,0)
	end)
	R.reg(c,q,2)
end
s.listed_series={0x7c3}
