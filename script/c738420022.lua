-- Grimorio Estelar - Pluma Estelar
Duel.LoadScript("grimorio_util.lua")
local s,id=GetID()
local G=Grimorio
local function f(c) return c:IsCode(738420017,738420027) and c:IsAbleToHand() end
function s.initial_effect(c)
	local e1=Effect.CreateEffect(c)
	e1:SetDescription(aux.Stringid(id,0))
	e1:SetCategory(CATEGORY_TOHAND+CATEGORY_SEARCH)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_FREE_CHAIN)
	e1:SetTarget(G.thtg(f,LOCATION_DECK+LOCATION_GRAVE))
	e1:SetOperation(G.thop(f,LOCATION_DECK+LOCATION_GRAVE))
	c:RegisterEffect(e1)
end
