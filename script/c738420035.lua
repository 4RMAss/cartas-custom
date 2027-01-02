-- Lía, Estrella Eterna
Duel.LoadScript("grimorio_util.lua")
local s,id=GetID()
local G=Grimorio
function s.initial_effect(c)
	G.FinalForm(c)
	G.Inherit(c)
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
	e1:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
	e1:SetCode(EFFECT_DESTROY_REPLACE)
	e1:SetRange(LOCATION_MZONE)
	e1:SetCountLimit(1)
	e1:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
		local h=e:GetHandler()
		if chk==0 then return not h:IsReason(REASON_REPLACE) and h:IsReason(REASON_BATTLE+REASON_EFFECT) end
		Duel.Hint(HINT_CARD,0,id)
		return true
	end)
	c:RegisterEffect(e1)
end
