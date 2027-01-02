-- Gato Astral
Duel.LoadScript("grimorio_util.lua")
local s,id=GetID()
local G=Grimorio
local function f(c) return c:IsSetCard(G.LIA_SET) and c:IsMonster() and c:IsAbleToHand() end
function s.initial_effect(c)
	local e1=Effect.CreateEffect(c)
	e1:SetDescription(aux.Stringid(id,0))
	e1:SetCategory(CATEGORY_TOHAND+CATEGORY_SEARCH)
	e1:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O)
	e1:SetProperty(EFFECT_FLAG_DELAY)
	e1:SetCode(EVENT_DESTROYED)
	e1:SetTarget(G.thtg(f,LOCATION_DECK))
	e1:SetOperation(G.thop(f,LOCATION_DECK))
	c:RegisterEffect(e1)
end
