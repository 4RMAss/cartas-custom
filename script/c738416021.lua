-- Testamentum Jonás, el Profeta Rebelde
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	local a=R.eff(c,id,0,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_TO_GRAVE,nil,nil,nil,nil,nil,function(e,tp)
		local c=e:GetHandler()
		if not c:IsRelateToEffect(e) then return end
		local turn=Duel.GetTurnCount()
		c:RegisterFlagEffect(id,RESET_EVENT+RESETS_STANDARD,0,1)
		local s1=R.eff(c,id,nil,EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS,EVENT_PHASE+PHASE_STANDBY,nil,nil,function()
			return Duel.GetTurnPlayer()==tp and Duel.GetTurnCount()~=turn
		end,nil,nil,function(e)
			if c:GetFlagEffect(id)>0 and Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and c:IsCanBeSpecialSummoned(e,0,tp,false,false)
				and Duel.SelectYesNo(tp,aux.Stringid(id,2)) and Duel.SpecialSummon(c,0,tp,tp,false,false,POS_FACEUP)>0 then
				R.temp(c,c,EFFECT_LEAVE_FIELD_REDIRECT,LOCATION_REMOVED,RESET_EVENT+RESETS_REDIRECT,EFFECT_FLAG_CANNOT_DISABLE)
			end
			e:Reset()
		end)
		s1:SetCountLimit(1)
		Duel.RegisterEffect(s1,tp)
	end,EFFECT_FLAG_DELAY)
	a:SetCountLimit(1,{id,0})
	c:RegisterEffect(a)
	local f=function(tc) return R.isT(tc) and tc:IsSpellTrap() end
	local b=R.eff(c,id,1,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_SPSUMMON_SUCCESS,nil,CATEGORY_TOHAND,function(e) return e:GetHandler():IsPreviousLocation(LOCATION_GRAVE) end,nil,R.thtg(f,LOCATION_GRAVE),R.thop(f,LOCATION_GRAVE),EFFECT_FLAG_DELAY)
	b:SetCountLimit(1,{id,1})
	c:RegisterEffect(b)
end
s.listed_series={0x7b2}
