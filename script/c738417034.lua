-- Bot Coloso Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetType(EFFECT_TYPE_SINGLE)
	e:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e:SetCode(EFFECT_SUMMON_PROC)
	e:SetCondition(function(e,c,minc) if c==nil then return true end return minc==0 and c:IsLevelAbove(5) and Duel.GetLocationCount(c:GetControler(),LOCATION_MZONE)>0 end)
	e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp,c) R.temp(c,c,EFFECT_SET_BASE_ATTACK,1200,RESET_EVENT+(RESETS_STANDARD&~RESET_TOFIELD)) end)
	c:RegisterEffect(e)
	R.grant(c,function(h,rc) R.temp(h,rc,EFFECT_UPDATE_ATTACK,300,RESET_EVENT+RESETS_STANDARD) end,id,1)
end
s.listed_series={0x7c3}
