-- Testamentum Abel, el Justo
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	local a=R.eff(c,id,0,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_TO_GRAVE,nil,CATEGORY_TOHAND,nil,nil,R.thtg(R.trap,LOCATION_DECK),R.thop(R.trap,LOCATION_DECK),EFFECT_FLAG_DELAY)
	a:SetCountLimit(1,{id,0})
	c:RegisterEffect(a)
	local b=R.eff(c,id,1,EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_O,EVENT_ATTACK_ANNOUNCE,LOCATION_HAND,CATEGORY_SPECIAL_SUMMON,function(e,tp) return Duel.GetAttacker():IsControler(1-tp) and Duel.GetAttackTarget()==nil end,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		local c=e:GetHandler()
		if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and c:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP_DEFENSE) end
		Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,c,1,0,0)
	end,function(e,tp)
		local c=e:GetHandler()
		if c:IsRelateToEffect(e) then Duel.SpecialSummon(c,0,tp,tp,false,false,POS_FACEUP_DEFENSE) end
	end)
	b:SetCountLimit(1,{id,1})
	c:RegisterEffect(b)
end
s.listed_series={0x7b2}
