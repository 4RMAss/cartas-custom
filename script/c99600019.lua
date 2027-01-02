-- Oathfallen Judge
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local function f(c) return OC.spell(c) and not c:IsType(TYPE_FIELD) end
	for _,code in ipairs({EVENT_SUMMON_SUCCESS,EVENT_SPSUMMON_SUCCESS}) do
		local e=OC.trig(c,id,code,nil,OC.thtg(f,LOCATION_DECK),OC.thop(f,LOCATION_DECK))
		e:SetCountLimit(1,id)
	end
	local b=Effect.CreateEffect(c)
	b:SetType(EFFECT_TYPE_SINGLE)
	b:SetCode(EFFECT_INDESTRUCTABLE_COUNT)
	b:SetCountLimit(1)
	b:SetCondition(function(e) return OC.count(e:GetHandlerPlayer())>=3 end)
	b:SetValue(function(e,re,r,rp) return (r&REASON_BATTLE)~=0 end)
	c:RegisterEffect(b)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
