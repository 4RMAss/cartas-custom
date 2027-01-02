-- Testamentum Jesús, el Salvador
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	Xyz.AddProcedure(c,nil,8,2,function(tc) return R.xyz(tc) and tc:IsRank(6) end,aux.Stringid(id,0))
	c:EnableReviveLimit()
	local function af(tc) return R.mon(tc) end
	local a=R.eff(c,id,1,EFFECT_TYPE_IGNITION,nil,LOCATION_MZONE,CATEGORY_RECOVER,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(af,tp,LOCATION_GRAVE,0,1,nil) end
	end,function(e,tp)
		local c=e:GetHandler()
		if not c:IsRelateToEffect(e) then return end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_XMATERIAL)
		local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(af),tp,LOCATION_GRAVE,0,1,1,nil)
		if #g>0 then Duel.Overlay(c,g) Duel.Recover(tp,500,REASON_EFFECT) end
	end)
	a:SetCountLimit(1)
	c:RegisterEffect(a)
	local q=R.eff(c,id,2,EFFECT_TYPE_QUICK_O,EVENT_FREE_CHAIN,LOCATION_MZONE,CATEGORY_DISABLE,nil,R.detach(2),function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(Card.IsFaceup,tp,0,LOCATION_MZONE,1,nil) end
	end,function(e,tp)
		local c=e:GetHandler()
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
 local g=Duel.SelectMatchingCard(tp,Card.IsFaceup,tp,0,LOCATION_MZONE,1,1,nil)
		for tc in g:Iter() do
			Duel.NegateRelatedChain(tc,RESET_TURN_SET)
			R.temp(c,tc,EFFECT_DISABLE)
			R.temp(c,tc,EFFECT_DISABLE_EFFECT,RESET_TURN_SET)
		end
	end)
	q:SetCountLimit(1)
	q:SetHintTiming(0,TIMINGS_CHECK_MONSTER+TIMING_BATTLE_START)
	c:RegisterEffect(q)
	local d=R.eff(c,id,3,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_DESTROYED,nil,nil,nil,nil,nil,function(e,tp)
		local c=e:GetHandler()
		local turn=Duel.GetTurnCount()
		local fid=c:GetFieldID()
		c:RegisterFlagEffect(id,RESET_EVENT+RESETS_STANDARD,0,1)
		local s1=R.eff(c,id,nil,EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS,EVENT_PHASE+PHASE_STANDBY,nil,nil,function(e)
			return Duel.GetTurnPlayer()==tp and Duel.GetTurnCount()~=turn
		end,nil,nil,function(e)
			if c:GetFlagEffect(id)>0 and Duel.GetLocationCountFromEx(tp)+Duel.GetLocationCount(tp,LOCATION_MZONE)>0
				and c:IsCanBeSpecialSummoned(e,0,tp,false,false) and Duel.SelectYesNo(tp,aux.Stringid(id,4)) then
				Duel.SpecialSummon(c,0,tp,tp,false,false,POS_FACEUP)
			end
			e:Reset()
		end)
		s1:SetCountLimit(1)
		Duel.RegisterEffect(s1,tp)
	end)
	d:SetCountLimit(1,{id,3},EFFECT_COUNT_CODE_DUEL)
	c:RegisterEffect(d)
end
s.listed_series={0x7b2}
