-- Seraph Choir Wyvern
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local e=SC.trig(c,id,EVENT_BATTLE_DESTROYING,aux.bdocon,nil,function(e,tp) Duel.Recover(tp,500,REASON_EFFECT)
 local f=function(c) return SC.mon(c) and c:IsLevelBelow(4) and c:IsAbleToHand() end
 if SC.has(tp,f,LOCATION_GRAVE,nil) and Duel.SelectYesNo(tp,aux.Stringid(id,1)) then SC.search(tp,f,LOCATION_GRAVE) end
 end,true)
 e:SetCountLimit(1,id)
 SC.flush()
end
s.listed_series={SC.SET}
