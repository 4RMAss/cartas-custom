-- Testamentum Josué, el Conquistador
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	R.onsum(c,id,0,0,CATEGORY_DESTROY,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(Card.IsSpellTrap,tp,0,LOCATION_ONFIELD,1,nil) end
		Duel.SetOperationInfo(0,CATEGORY_DESTROY,nil,1,1-tp,LOCATION_ONFIELD)
	end,function(e,tp)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
		Duel.Destroy(Duel.SelectMatchingCard(tp,Card.IsSpellTrap,tp,0,LOCATION_ONFIELD,1,1,nil),REASON_EFFECT)
	end,true,function(e,tp) return Duel.IsExistingMatchingCard(R.fmon,tp,LOCATION_MZONE,0,1,e:GetHandler()) end)
	R.mat(c,EFFECT_PIERCE)
end
s.listed_series={0x7b2}
