-- Testamentum La Paloma de la Paz
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	local lf=function(tc) return R.fmon(tc) and tc:HasLevel() end
	local a=R.eff(c,id,0,EFFECT_TYPE_IGNITION,nil,LOCATION_HAND,CATEGORY_SPECIAL_SUMMON,function(e,tp) return R.has(tp,R.fmon) end,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		local c=e:GetHandler()
		if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and c:IsCanBeSpecialSummoned(e,0,tp,false,false) end
		Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,c,1,0,0)
	end,function(e,tp)
		local c=e:GetHandler()
		if not c:IsRelateToEffect(e) or Duel.SpecialSummon(c,0,tp,tp,false,false,POS_FACEUP)==0 then return end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
		local tc=Duel.SelectMatchingCard(tp,lf,tp,LOCATION_MZONE,0,1,1,c):GetFirst()
		if tc then
			Duel.HintSelection(Group.FromCards(tc),true)
			R.temp(c,c,EFFECT_CHANGE_LEVEL,tc:GetLevel(),RESET_EVENT+RESETS_STANDARD)
		end
	end)
	a:SetCountLimit(1,id)
	c:RegisterEffect(a)
end
s.listed_series={0x7b2}
