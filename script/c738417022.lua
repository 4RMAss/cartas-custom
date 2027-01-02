-- Micro Vigía Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local e=R.eff(c,id,0,EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_O,EVENT_ATTACK_ANNOUNCE,LOCATION_HAND,CATEGORY_SPECIAL_SUMMON,function(e,tp) return Duel.GetAttacker():IsControler(1-tp) and Duel.GetAttackTarget()==nil end,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and e:GetHandler():IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP_DEFENSE) end
		Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,e:GetHandler(),1,0,0)
	end,function(e,tp) local h=e:GetHandler() if h:IsRelateToEffect(e) then Duel.SpecialSummon(h,0,tp,tp,false,false,POS_FACEUP_DEFENSE) end end)
	R.reg(c,e,1)
	R.grant(c,function(h,rc)
		local i=R.temp(h,rc,EFFECT_INDESTRUCTABLE_COUNT,function(e,re,r) return (r&REASON_BATTLE)~=0 end,RESET_EVENT+RESETS_STANDARD)
		i:SetCountLimit(1)
	end)
end
s.listed_series={0x7c3}
