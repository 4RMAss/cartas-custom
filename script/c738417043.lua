-- Bot Reciclador Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	R.asmat(c,id,0,1,CATEGORY_RECOVER,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return true end end,function(e,tp) Duel.Recover(tp,500,REASON_EFFECT) end)
end
s.listed_series={0x7c3}
