-- Antivirus Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local e=R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_CHAINING,nil,CATEGORY_NEGATE+CATEGORY_DESTROY,function(e,tp,eg,ep,ev,re,r,rp)
		if ep==tp or not Duel.IsChainNegatable(ev) then return false end
		local ex,tg=Duel.GetOperationInfo(ev,CATEGORY_DESTROY)
		return ex and tg and tg:IsExists(function(tc) return R.isS(tc) and tc:IsControler(tp) and tc:IsOnField() end,1,nil)
	end,R.pay(2),function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return true end
		Duel.SetOperationInfo(0,CATEGORY_NEGATE,eg,1,0,0)
	end,function(e,tp,eg,ep,ev,re)
		if Duel.NegateActivation(ev) and re:GetHandler():IsRelateToEffect(re) then Duel.Destroy(eg,REASON_EFFECT) end
	end)
	e:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH) c:RegisterEffect(e)
end
s.listed_series={0x7c3}
