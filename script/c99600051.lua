-- Oathfallen Archangel Semyaza, the Oathbreaker
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	c:EnableReviveLimit()
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,OC.SET),1,99)
	local f=function(c) return c:IsSetCard(OC.CON) end
	OC.trig(c,id,EVENT_SPSUMMON_SUCCESS,OC.sync,OC.thtg(f,LOCATION_DECK+LOCATION_GRAVE),OC.thop(f,LOCATION_DECK+LOCATION_GRAVE),false)
	local q=Effect.CreateEffect(c)
	q:SetDescription(aux.Stringid(id,0))
	q:SetCategory(CATEGORY_DISABLE)
	q:SetType(EFFECT_TYPE_QUICK_O)
	q:SetCode(EVENT_CHAINING)
	q:SetRange(LOCATION_MZONE)
	q:SetCountLimit(1)
	q:SetCondition(function(e,tp,eg,ep,ev,re,r,rp) return rp==1-tp and re:IsHasType(EFFECT_TYPE_ACTIVATE) and Duel.IsChainNegatable(ev) end)
	q:SetCost(OC.cobro(4))
	q:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return true end end)
	q:SetOperation(function(e,tp,eg,ep,ev,re) if Duel.NegateActivation(ev) and re:GetHandler():IsRelateToEffect(re) then Duel.Destroy(eg,REASON_EFFECT) end end)
	c:RegisterEffect(q)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
