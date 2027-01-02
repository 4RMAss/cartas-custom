-- Sensor Óptico Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local f=function(tc) return tc:IsFaceup() and tc:IsCanChangePosition() end
	R.onsum(c,id,0,1,CATEGORY_POSITION,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(f,tp,0,LOCATION_MZONE,1,nil) end end,function(e,tp)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_POSCHANGE)
		local g=Duel.SelectMatchingCard(tp,f,tp,0,LOCATION_MZONE,1,1,nil)
		if #g>0 then Duel.ChangePosition(g,POS_FACEUP_DEFENSE,POS_FACEDOWN_DEFENSE,POS_FACEUP_ATTACK,POS_FACEUP_ATTACK) end
	end,"n")
end
s.listed_series={0x7c3}
