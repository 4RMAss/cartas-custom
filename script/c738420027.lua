-- Grimorio Estelar - Conjunción Lunar
Duel.LoadScript("grimorio_util.lua")
local s,id=GetID()
local G=Grimorio
function s.initial_effect(c)
	local e1=Effect.CreateEffect(c)
	e1:SetDescription(aux.Stringid(id,0))
	e1:SetCategory(CATEGORY_SPECIAL_SUMMON+CATEGORY_FUSION_SUMMON)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_FREE_CHAIN)
	e1:SetHintTiming(0,TIMING_END_PHASE|TIMINGS_CHECK_MONSTER)
	e1:SetTarget(G.ConjunctionTG(false))
	e1:SetOperation(G.ConjunctionOP(false))
	c:RegisterEffect(e1)
end
