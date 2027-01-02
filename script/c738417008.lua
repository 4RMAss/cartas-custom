-- Bit Chispa Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	R.handproc(c,id,function(tp) return R.has(tp,R.fmon) end,true)
	local e=R.eff(c,id,0,EFFECT_TYPE_IGNITION,nil,LOCATION_GRAVE,CATEGORY_SPECIAL_SUMMON,nil,R.pay(1),function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and e:GetHandler():IsCanBeSpecialSummoned(e,0,tp,false,false) end
		Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,e:GetHandler(),1,0,0)
	end,function(e,tp)
		local h=e:GetHandler()
		if h:IsRelateToEffect(e) and Duel.SpecialSummon(h,0,tp,tp,false,false,POS_FACEUP)>0 then R.temp(h,h,EFFECT_LEAVE_FIELD_REDIRECT,LOCATION_REMOVED,RESET_EVENT+RESETS_REDIRECT,EFFECT_FLAG_CANNOT_DISABLE) end
	end)
	e:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH)
	c:RegisterEffect(e)
end
s.listed_series={0x7c3}
