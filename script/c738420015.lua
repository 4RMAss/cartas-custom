-- Búho del Grimorio
Duel.LoadScript("grimorio_util.lua")
local s,id=GetID()
local G=Grimorio
function s.initial_effect(c)
	local e1=Effect.CreateEffect(c)
	e1:SetDescription(aux.Stringid(id,0))
	e1:SetCategory(CATEGORY_TOHAND+CATEGORY_SEARCH)
	e1:SetType(EFFECT_TYPE_IGNITION)
	e1:SetRange(LOCATION_HAND)
	e1:SetCost(Cost.SelfDiscard)
	e1:SetTarget(G.thtg(G.LiaSearch,LOCATION_DECK))
	e1:SetOperation(G.thop(G.LiaSearch,LOCATION_DECK))
	c:RegisterEffect(e1)
end
