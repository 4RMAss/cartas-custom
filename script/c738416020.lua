-- Testamentum Daniel, el Fiel
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	R.onsum(c,id,0,0,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(Card.IsFaceup,tp,0,LOCATION_MZONE,1,nil) end
	end,function(e,tp)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
		local tc=Duel.SelectMatchingCard(tp,Card.IsFaceup,tp,0,LOCATION_MZONE,1,1,nil):GetFirst()
		if tc then
			local n=Duel.GetTurnPlayer()==tp and 2 or 1
			R.temp(e:GetHandler(),tc,EFFECT_CANNOT_ATTACK,nil,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END+RESET_OPPO_TURN)
		end
	end,true)
	R.mat(c,EFFECT_INDESTRUCTABLE_EFFECT,function(e,re) return re:IsActiveType(TYPE_TRAP) end)
end
s.listed_series={0x7b2}
