-- Testamentum Moisés, el Pastor
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	local f=function(tc) return (R.trap(tc) or R.lv4(tc)) and not tc:IsCode(id) end
	R.onsum(c,id,0,0,CATEGORY_TOHAND,R.thtg(f,LOCATION_DECK),R.thop(f,LOCATION_DECK),true)
	local e=R.mat(c,EFFECT_INDESTRUCTABLE_COUNT,function(e,re,r) return (r&REASON_BATTLE)~=0 end)
	e:SetCountLimit(1)
end
s.listed_series={0x7b2}
