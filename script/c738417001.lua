-- Centro de Datos Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	c:EnableCounterPermit(R.CT)
	c:SetCounterLimit(R.CT,5)
	local e=R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_FREE_CHAIN,nil,CATEGORY_TOHAND,nil,nil,nil,function(e,tp)
		if not e:GetHandler():IsRelateToEffect(e) then return end
		local f=R.lvmax(4)
		if Duel.IsExistingMatchingCard(f,tp,LOCATION_DECK,0,1,nil) and Duel.SelectYesNo(tp,aux.Stringid(id,1)) then R.thdo(tp,f,LOCATION_DECK) end
	end)
	e:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH) c:RegisterEffect(e)
	local a=R.eff(c,id,nil,EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS,EVENT_SPSUMMON_SUCCESS,LOCATION_FZONE,nil,nil,nil,nil,function(e,tp,eg)
		if eg:IsExists(function(tc) return R.syn(tc) and tc:IsSummonType(SUMMON_TYPE_SYNCHRO) and tc:IsSummonPlayer(tp) end,1,nil) then e:GetHandler():AddCounter(R.CT,1) end
	end)
	c:RegisterEffect(a)
	local u=R.eff(c,id,nil,EFFECT_TYPE_FIELD,EFFECT_UPDATE_ATTACK,LOCATION_FZONE)
	u:SetTargetRange(LOCATION_MZONE,0)
	u:SetTarget(function(e,tc) return R.fmon(tc) end)
	u:SetValue(function(e) return e:GetHandler():GetCounter(R.CT)*100 end)
	c:RegisterEffect(u)
	local d=R.eff(c,id,0,EFFECT_TYPE_IGNITION,nil,LOCATION_FZONE,CATEGORY_DRAW,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return e:GetHandler():IsCanRemoveCounter(tp,R.CT,3,REASON_COST) end
		e:GetHandler():RemoveCounter(tp,R.CT,3,REASON_COST)
	end,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsPlayerCanDraw(tp,1) end
	end,function(e,tp) Duel.Draw(tp,1,REASON_EFFECT) end)
	d:SetCountLimit(1)
	c:RegisterEffect(d)
	local p=R.eff(c,id,nil,EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS,EFFECT_DESTROY_REPLACE,LOCATION_FZONE,nil,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		local c=e:GetHandler()
		if chk==0 then return c:IsReason(REASON_EFFECT) and not c:IsReason(REASON_REPLACE) and c:IsCanRemoveCounter(tp,R.CT,2,REASON_EFFECT) end
		return Duel.SelectEffectYesNo(tp,c,96)
	end,function(e,tp) e:GetHandler():RemoveCounter(tp,R.CT,2,REASON_EFFECT) end,EFFECT_FLAG_SINGLE_RANGE)
	c:RegisterEffect(p)
end
s.listed_series={0x7c3}
