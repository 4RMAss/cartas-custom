-- Purgador de Memoria Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	R.synchro(c)
	local q=R.eff(c,id,0,EFFECT_TYPE_QUICK_O,EVENT_FREE_CHAIN,LOCATION_MZONE,CATEGORY_REMOVE,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(Card.IsAbleToRemove,tp,0,LOCATION_GRAVE,1,nil) end
		Duel.SetOperationInfo(0,CATEGORY_REMOVE,nil,1,1-tp,LOCATION_GRAVE)
	end,function(e,tp)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_REMOVE)
		local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(Card.IsAbleToRemove),tp,0,LOCATION_GRAVE,1,1,nil)
		if #g>0 then Duel.Remove(g,POS_FACEUP,REASON_EFFECT) end
	end)
	R.reg(c,q,1)
	local l=R.eff(c,id,1,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_LEAVE_FIELD,nil,CATEGORY_TOHAND,function(e) return e:GetHandler():IsPreviousLocation(LOCATION_MZONE) end,nil,R.thtg(R.isS,LOCATION_GRAVE),R.thop(R.isS,LOCATION_GRAVE),EFFECT_FLAG_DELAY)
	R.reg(c,l,2)
end
s.listed_series={0x7c3}
