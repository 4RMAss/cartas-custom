-- Testamentum Adán, el Primer Hombre
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	local f=function(tc) return tc:IsCode(R.id(8)) end
	R.onsum(c,id,0,0,CATEGORY_TOHAND,R.thtg(f,LOCATION_DECK),R.thop(f,LOCATION_DECK),false)
	local u=R.eff(c,id,nil,EFFECT_TYPE_FIELD,EFFECT_UPDATE_ATTACK,LOCATION_MZONE,nil,function(e) return R.has(e:GetHandlerPlayer(),function(tc) return tc:IsFaceup() and tc:IsCode(R.id(8)) end) end)
	u:SetTargetRange(LOCATION_MZONE,0)
	u:SetTarget(function(e,tc) return R.isT(tc) end)
	u:SetValue(200)
	c:RegisterEffect(u)
end
s.listed_series={0x7b2}
