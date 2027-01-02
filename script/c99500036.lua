-- Seraph Choir Trumpet
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local f=function(c) return SC.fmon(c) and c:HasLevel() end
	local e=SC.act(c,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(tp) and f(chkc) end
		if chk==0 then return Duel.IsExistingTarget(f,tp,LOCATION_MZONE,0,1,nil) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
		Duel.SelectTarget(tp,f,tp,LOCATION_MZONE,0,1,1,nil)
	end,function(e,tp)
		local tc=Duel.GetFirstTarget()
		if not (tc:IsRelateToEffect(e) and tc:IsFaceup()) then return end
		local down=tc:GetLevel()>1 and Duel.SelectOption(tp,aux.Stringid(id,0),aux.Stringid(id,1))==1
		local v
		if not down then v=Duel.AnnounceNumber(tp,1,2)
		elseif tc:GetLevel()>2 then v=-Duel.AnnounceNumber(tp,1,2)
		else v=-1 end
		SC.give(e:GetHandler(),tc,EFFECT_UPDATE_LEVEL,v,RESET_PHASE+PHASE_END)
	end)
	e:SetProperty(EFFECT_FLAG_CARD_TARGET)
	SC.flush()
end
s.listed_series={SC.SET}
