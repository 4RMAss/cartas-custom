-- Oathfallen Archangel Belial, the Deceiver
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	c:EnableReviveLimit()
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,OC.SET),1,99)
	local tg,op=OC.pick1(function(c) return c:IsFaceup() and c:IsCanChangePosition() end,0,LOCATION_MZONE,function(e,tp,tc) Duel.ChangePosition(tc,POS_FACEUP_DEFENSE,POS_FACEUP_DEFENSE,POS_FACEUP_ATTACK,POS_FACEUP_ATTACK) end,HINTMSG_POSCHANGE)
	OC.ign(c,id,nil,tg,op,EFFECT_FLAG_CARD_TARGET)
	local q=Effect.CreateEffect(c)
	q:SetDescription(aux.Stringid(id,0))
	q:SetCategory(CATEGORY_DISABLE)
	q:SetType(EFFECT_TYPE_QUICK_O)
	q:SetCode(EVENT_CHAINING)
	q:SetRange(LOCATION_MZONE)
	q:SetCountLimit(1)
	q:SetCondition(function(e,tp,eg,ep,ev,re,r,rp) return rp==1-tp and re:IsActiveType(TYPE_MONSTER) and Duel.IsChainDisablable(ev) end)
	q:SetCost(OC.cobro(3))
	q:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return true end end)
	q:SetOperation(function(e,tp,eg,ep,ev) Duel.NegateEffect(ev) end)
	c:RegisterEffect(q)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
