-- Testamentum Moisés, en el Sinaí
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	Xyz.AddProcedure(c,aux.FilterBoolFunctionEx(Card.IsSetCard,R.SET),8,2)
	c:EnableReviveLimit()
	local q=R.eff(c,id,0,EFFECT_TYPE_QUICK_O,EVENT_FREE_CHAIN,LOCATION_MZONE,CATEGORY_DESTROY+CATEGORY_DAMAGE,nil,R.detach(1),function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(aux.TRUE,tp,0,LOCATION_ONFIELD,1,nil) end
		Duel.SetOperationInfo(0,CATEGORY_DESTROY,nil,1,1-tp,LOCATION_ONFIELD)
	end,function(e,tp)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
		local tc=Duel.SelectMatchingCard(tp,aux.TRUE,tp,0,LOCATION_ONFIELD,1,1,nil):GetFirst()
		if not tc then return end
		local atk=(tc:IsLocation(LOCATION_MZONE) and tc:IsFaceup()) and math.max(tc:GetBaseAttack(),0) or 0
		if Duel.Destroy(tc,REASON_EFFECT)>0 and atk>0 then Duel.Damage(1-tp,math.min(1000,math.floor(atk/2)),REASON_EFFECT) end
	end)
	q:SetCountLimit(1,{id,0})
	q:SetHintTiming(0,TIMINGS_CHECK_MONSTER)
	c:RegisterEffect(q)
	local f=function(tc) return tc:IsCode(R.id(37)) or R.spell(tc) end
	local a=R.eff(c,id,1,EFFECT_TYPE_IGNITION,nil,LOCATION_MZONE,CATEGORY_TOHAND,nil,R.detach(1),R.thtg(f,LOCATION_DECK+LOCATION_GRAVE),R.thop(f,LOCATION_DECK+LOCATION_GRAVE))
	a:SetCountLimit(1,{id,1})
	c:RegisterEffect(a)
	local u=R.eff(c,id,nil,EFFECT_TYPE_FIELD,EFFECT_UPDATE_ATTACK,LOCATION_MZONE,nil,function(e) return R.matnamed(e:GetHandler(),R.MOISES) end)
	u:SetTargetRange(0,LOCATION_MZONE)
	u:SetValue(-500)
	c:RegisterEffect(u)
end
s.listed_series={0x7b2}
