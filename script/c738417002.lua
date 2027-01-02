-- Omega, la Superinteligencia Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	R.synchro(c,true,2)
	local z=R.eff(c,id,nil,EFFECT_TYPE_SINGLE,EFFECT_SPSUMMON_CONDITION,nil,nil,nil,nil,nil,nil,EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	z:SetValue(aux.synlimit)
	c:RegisterEffect(z)
	local i=R.eff(c,id,nil,EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS,EFFECT_DESTROY_REPLACE,LOCATION_MZONE,nil,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
        local h=e:GetHandler()
        if chk==0 then return h:IsReason(REASON_EFFECT) and h:GetReasonPlayer()==1-tp and not h:IsReason(REASON_REPLACE) and Duel.IsCanRemoveCounter(tp,1,0,R.CT,1,REASON_EFFECT) end
        return Duel.SelectEffectYesNo(tp,h,96)
    end,function(e,tp) Duel.RemoveCounter(tp,1,0,R.CT,1,REASON_EFFECT) end,EFFECT_FLAG_SINGLE_RANGE)
    i:SetCountLimit(1)
	c:RegisterEffect(i)
	local q=R.eff(c,id,0,EFFECT_TYPE_QUICK_O,EVENT_CHAINING,LOCATION_MZONE,CATEGORY_NEGATE+CATEGORY_DESTROY,function(e,tp,eg,ep,ev,re,r,rp) return ep==1-tp and not e:GetHandler():IsStatus(STATUS_BATTLE_DESTROYED) and Duel.IsChainNegatable(ev) end,R.pay(2),function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return true end
		Duel.SetOperationInfo(0,CATEGORY_NEGATE,eg,1,0,0)
	end,function(e,tp,eg,ep,ev,re)
		if Duel.NegateActivation(ev) and re:GetHandler():IsRelateToEffect(re) then Duel.Destroy(eg,REASON_EFFECT) end
	end,EFFECT_FLAG_DAMAGE_STEP+EFFECT_FLAG_DAMAGE_CAL)
	R.reg(c,q,1)
	local f=function(tc) return R.mon(tc) and tc:IsType(TYPE_SYNCHRO) and tc:IsLevel(8) end
	local l=R.eff(c,id,1,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_LEAVE_FIELD,nil,CATEGORY_SPECIAL_SUMMON,function(e,tp,eg,ep,ev,re,r,rp) local h=e:GetHandler() return rp==1-tp and h:IsPreviousControler(tp) and h:IsPreviousLocation(LOCATION_MZONE) end,nil,R.sptg(f,LOCATION_GRAVE),R.spop(f,LOCATION_GRAVE),EFFECT_FLAG_DELAY)
	R.reg(c,l,2)
end
s.listed_series={0x7c3}
