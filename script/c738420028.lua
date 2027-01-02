-- Grimorio Estelar - Agua
Duel.LoadScript("grimorio_util.lua")
local s,id=GetID()
local G=Grimorio
local eff={}
local function f(c) return c:IsSetCard(G.SET) and c:IsAbleToHand() end
eff.category=CATEGORY_TOHAND
eff.tg=G.thtg(f,LOCATION_GRAVE)
local tg=eff.tg
eff.tg=function(e,tp,chk) return tg(e,tp,nil,nil,nil,nil,nil,nil,chk) end
eff.op=G.thop(f,LOCATION_GRAVE)
function s.initial_effect(c)
	G.ModeSpell(c,G.C(31),eff)
end
