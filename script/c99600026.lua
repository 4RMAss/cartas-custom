-- Oathfallen Abyss Court
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local function f(c) return c:IsSetCard(OC.CON) end
	OC.act(c,nil,nil,nil,function(e,tp)
		if e:GetHandler():IsRelateToEffect(e) and OC.has(tp,f,LOCATION_DECK,nil) and Duel.SelectYesNo(tp,aux.Stringid(id,0)) then OC.search(tp,f,LOCATION_DECK) end
	end)
	local t=function(e,c) return c:IsSetCard(OC.SET) end
	OC.field(c,LOCATION_FZONE,EFFECT_UPDATE_ATTACK,LOCATION_MZONE,0,t,200)
	OC.field(c,LOCATION_FZONE,EFFECT_UPDATE_DEFENSE,LOCATION_MZONE,0,t,200)
	local k=OC.field(c,LOCATION_FZONE,EFFECT_INDESTRUCTABLE_COUNT,LOCATION_SZONE,0,function(e,c) return c:IsSetCard(OC.CON) end,function(e,re,r,rp) return (r&(REASON_BATTLE+REASON_EFFECT))~=0 end)
	k:SetCountLimit(1)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_O)
	e:SetCode(EVENT_PHASE+PHASE_STANDBY)
	e:SetRange(LOCATION_FZONE)
	e:SetCountLimit(1)
	e:SetCondition(function(e,tp) return Duel.GetTurnPlayer()==tp end)
	e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return OC.canadd(tp) end end)
	e:SetOperation(function(e,tp) OC.add(tp,1) end)
	c:RegisterEffect(e)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
