-- Testamentum Sansón, el Juez de la Fuerza
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	R.handproc(c,id,0,function(tp) return Duel.IsExistingMatchingCard(function(tc) return tc:IsFaceup() and tc:IsAttackAbove(2000) end,tp,0,LOCATION_MZONE,1,nil) end)
	local d=R.eff(c,id,0,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_DESTROYED,nil,CATEGORY_DESTROY,function(e,tp) return e:GetHandler():IsPreviousControler(tp) and e:GetHandler():IsPreviousLocation(LOCATION_MZONE) end,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(aux.TRUE,tp,0,LOCATION_MZONE,1,nil) end
		Duel.SetOperationInfo(0,CATEGORY_DESTROY,nil,1,1-tp,LOCATION_MZONE)
	end,function(e,tp)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
		Duel.Destroy(Duel.SelectMatchingCard(tp,aux.TRUE,tp,0,LOCATION_MZONE,1,1,nil),REASON_EFFECT)
	end,EFFECT_FLAG_DELAY)
	d:SetCountLimit(1,{id,1})
	c:RegisterEffect(d)
end
s.listed_series={0x7b2}
