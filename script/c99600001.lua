-- Oathfallen Outcast
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local function f(c) return c:IsSetCard(OC.CON) end
	OC.proc(c,id,function(tp) return Duel.GetFieldGroupCount(tp,LOCATION_MZONE,0)==0 end)
	local e=OC.trig(c,id,EVENT_SUMMON_SUCCESS,nil,OC.thtg(f,LOCATION_DECK),OC.thop(f,LOCATION_DECK))
	e:SetCountLimit(1,{id,1})
	local e2=e:Clone()
	e2:SetCode(EVENT_SPSUMMON_SUCCESS)
	OC.q[#OC.q+1]={c,e2}
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
