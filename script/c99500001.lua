-- Seraph Choir Novice
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local e=SC.trig(c,id,EVENT_SUMMON_SUCCESS,nil,SC.thtg(SC.trap,LOCATION_DECK),SC.thop(SC.trap,LOCATION_DECK))
	e:SetCountLimit(1,id)
 local e2=e:Clone()
 e2:SetCode(EVENT_SPSUMMON_SUCCESS)
 SC.q[#SC.q+1]={c,e2}
 SC.flush()
end
s.listed_series={SC.SET}
