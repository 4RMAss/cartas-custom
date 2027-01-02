-- Seraph Choir Whelp
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_SINGLE)
	e:SetCode(EFFECT_INDESTRUCTABLE_COUNT)
	e:SetCountLimit(1)
	e:SetCondition(function(e) return e:GetHandler():IsPosition(POS_FACEUP_DEFENSE) end)
	e:SetValue(function(e,re,r,rp) return (r&REASON_BATTLE)~=0 end)
	c:RegisterEffect(e)
	SC.flush()
end
s.listed_series={SC.SET}
