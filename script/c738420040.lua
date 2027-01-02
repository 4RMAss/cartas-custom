-- Dragoncito Cometa
Duel.LoadScript("grimorio_util.lua")
local s,id=GetID()
local G=Grimorio
function s.initial_effect(c)
	local es=Effect.CreateEffect(c)
	es:SetDescription(aux.Stringid(id,1))
	es:SetCategory(CATEGORY_TOHAND+CATEGORY_SEARCH)
	es:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O)
	es:SetProperty(EFFECT_FLAG_DELAY)
	es:SetCode(EVENT_SUMMON_SUCCESS)
	es:SetTarget(G.thtg(G.LiaSearch,LOCATION_DECK))
	es:SetOperation(G.thop(G.LiaSearch,LOCATION_DECK))
	c:RegisterEffect(es)
	local e1=Effect.CreateEffect(c)
	e1:SetDescription(aux.Stringid(id,0))
	e1:SetType(EFFECT_TYPE_FIELD)
	e1:SetCode(EFFECT_SPSUMMON_PROC)
	e1:SetProperty(EFFECT_FLAG_UNCOPYABLE)
	e1:SetRange(LOCATION_HAND)
	e1:SetCondition(function(e,c)
		if c==nil then return true end
		local tp=c:GetControler()
		return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and Duel.GetFieldGroupCount(tp,LOCATION_MZONE,0)==0
	end)
	c:RegisterEffect(e1)
end
