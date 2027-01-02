-- Administrador Supremo Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	R.synchro(c)
	local q=R.eff(c,id,0,EFFECT_TYPE_QUICK_O,EVENT_SPSUMMON,LOCATION_MZONE,CATEGORY_DISABLE_SUMMON+CATEGORY_DESTROY,function(e,tp,eg,ep) return ep==1-tp and Duel.GetCurrentChain(true)==0 end,function(e,tp,eg,ep,ev,re,r,rp,chk)
		local h=e:GetHandler()
		if chk==0 then return h:IsReleasable() and R.canpay(tp,2) end
        Duel.RemoveCounter(tp,1,0,R.CT,2,REASON_COST)
		Duel.Release(h,REASON_COST)
		h:RegisterFlagEffect(id,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END,0,1)
	end,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return true end
		Duel.SetOperationInfo(0,CATEGORY_DISABLE_SUMMON,eg,#eg,0,0)
		Duel.SetOperationInfo(0,CATEGORY_DESTROY,eg,#eg,0,0)
	end,function(e,tp,eg) Duel.NegateSummon(eg) Duel.Destroy(eg,REASON_EFFECT) end)
	R.reg(c,q,1)
	local b=R.eff(c,id,1,EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_O,EVENT_PHASE+PHASE_END,LOCATION_GRAVE,CATEGORY_SPECIAL_SUMMON,function(e) return e:GetHandler():GetFlagEffect(id)>0 end,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and e:GetHandler():IsCanBeSpecialSummoned(e,0,tp,false,false) end
		Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,e:GetHandler(),1,0,0)
	end,function(e,tp) local h=e:GetHandler() if h:IsRelateToEffect(e) then Duel.SpecialSummon(h,0,tp,tp,false,false,POS_FACEUP) end end)
	b:SetCountLimit(1)
	c:RegisterEffect(b)
end
s.listed_series={0x7c3}
