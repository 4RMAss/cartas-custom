-- Testamentum Goliat, el Gigante
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	local s1=Effect.CreateEffect(c)
	s1:SetDescription(aux.Stringid(id,0))
	s1:SetType(EFFECT_TYPE_SINGLE)
	s1:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	s1:SetCode(EFFECT_SUMMON_PROC)
	s1:SetCondition(function(e,c,minc)
		if c==nil then return true end
		return minc==0 and c:IsLevelAbove(5) and Duel.GetLocationCount(c:GetControler(),LOCATION_MZONE)>0
	end)
	s1:SetOperation(function(e,tp,eg,ep,ev,re,r,rp,c)
		R.temp(c,c,EFFECT_SET_BASE_ATTACK,1800,RESET_EVENT+(RESETS_STANDARD&~RESET_TOFIELD))
	end)
	c:RegisterEffect(s1)
	local f=function(tc) return tc:IsCode(R.id(5)) end
	local d=R.eff(c,id,1,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_DESTROYED,nil,CATEGORY_TOHAND,nil,nil,R.thtg(f,LOCATION_DECK+LOCATION_GRAVE),R.thop(f,LOCATION_DECK+LOCATION_GRAVE),EFFECT_FLAG_DELAY)
	d:SetCountLimit(1,id)
	c:RegisterEffect(d)
end
s.listed_series={0x7b2}
