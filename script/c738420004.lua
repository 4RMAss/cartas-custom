-- Grimorio Estelar - Luz
Duel.LoadScript("grimorio_util.lua")
local s,id=GetID()
local G=Grimorio
local eff={}
eff.category=CATEGORY_RECOVER
eff.tg=function(e,tp,chk)
	if chk==0 then return true end
	Duel.SetOperationInfo(0,CATEGORY_RECOVER,nil,0,tp,1000)
end
eff.op=function(e,tp) Duel.Recover(tp,1000,REASON_EFFECT) end
function s.initial_effect(c)
	G.ModeSpell(c,G.C(9),eff)
end
