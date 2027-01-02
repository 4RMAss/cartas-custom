-- Hacker Fantasma Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	R.synchro(c)
	local f=function(tc) return tc:IsType(TYPE_SPELL+TYPE_TRAP) end
	R.onsyn(c,id,0,1,CATEGORY_DESTROY,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(f,tp,0,LOCATION_ONFIELD,1,nil) end end,function(e,tp)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
		local g=Duel.SelectMatchingCard(tp,f,tp,0,LOCATION_ONFIELD,1,1,nil)
		if #g>0 then Duel.Destroy(g,REASON_EFFECT) end
	end)
	local e=R.eff(c,id,1,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_BATTLE_DAMAGE,nil,nil,function(e,tp,eg,ep) return ep==1-tp end,nil,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.GetFieldGroupCount(tp,0,LOCATION_HAND)>0 end end,function(e,tp)
		local g=Duel.GetFieldGroup(tp,0,LOCATION_HAND)
		Duel.ConfirmCards(tp,g)
		Duel.ShuffleHand(1-tp)
	end)
	R.reg(c,e,2)
end
s.listed_series={0x7c3}
