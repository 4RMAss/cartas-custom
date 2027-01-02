-- Testamentum La Honda de David
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	local big=function(tc,atk) return tc:IsFaceup() and tc:GetAttack()>atk end
	local mine=function(tc,tp) return R.fmon(tc) and Duel.IsExistingTarget(big,tp,0,LOCATION_MZONE,1,nil,tc:GetAttack()) end
	local a=R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_FREE_CHAIN,nil,CATEGORY_DESTROY+CATEGORY_DAMAGE,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return false end
		if chk==0 then return Duel.IsExistingTarget(mine,tp,LOCATION_MZONE,0,1,nil,tp) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TARGET)
		local tc=Duel.SelectTarget(tp,mine,tp,LOCATION_MZONE,0,1,1,nil,tp):GetFirst()
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
		local g=Duel.SelectTarget(tp,big,tp,0,LOCATION_MZONE,1,1,nil,tc:GetAttack())
		e:SetLabelObject(tc)
		Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,1,0,0)
	end,function(e,tp)
		local mc=e:GetLabelObject()
		local g=Duel.GetChainInfo(0,CHAININFO_TARGET_CARDS)
		local oc=g:Filter(Card.IsControler,nil,1-tp):GetFirst()
		if not (mc and mc:IsRelateToEffect(e) and oc and oc:IsRelateToEffect(e)) then return end
		local david=R.named(mc,R.DAVID)
		if Duel.Destroy(oc,REASON_EFFECT)>0 and david then Duel.Damage(1-tp,500,REASON_EFFECT) end
	end,EFFECT_FLAG_CARD_TARGET)
	a:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH)
	a:SetHintTiming(TIMING_DAMAGE_STEP,TIMINGS_CHECK_MONSTER)
	c:RegisterEffect(a)
end
s.listed_series={0x7b2}
