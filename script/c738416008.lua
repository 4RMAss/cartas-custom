-- Testamentum Eva, la Primera Mujer
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	R.handproc(c,id,0,function(tp) return R.has(tp,function(tc) return tc:IsFaceup() and tc:IsCode(R.id(7)) end) end)
	R.onsum(c,id,0,1,CATEGORY_DRAW+CATEGORY_HANDES,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsPlayerCanDraw(tp,1) end
		Duel.SetOperationInfo(0,CATEGORY_DRAW,nil,0,tp,1)
	end,function(e,tp)
		if Duel.Draw(tp,1,REASON_EFFECT)>0 then
			Duel.ShuffleHand(tp)
			Duel.BreakEffect()
			Duel.DiscardHand(tp,nil,1,1,REASON_EFFECT+REASON_DISCARD)
		end
	end,true)
end
s.listed_series={0x7b2}
