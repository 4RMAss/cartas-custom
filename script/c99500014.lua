-- Seraph Choir Oracle
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	for _,code in ipairs({EVENT_SUMMON_SUCCESS}) do
		local e=SC.trig(c,id,code,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
			if chk==0 then return Duel.IsPlayerCanDraw(tp,1) end
			Duel.SetOperationInfo(0,CATEGORY_DRAW,nil,0,tp,1)
		end,function(e,tp) Duel.Draw(tp,1,REASON_EFFECT) end)
		e:SetCountLimit(1,id)
	end
	SC.flush()
end
s.listed_series={SC.SET}
