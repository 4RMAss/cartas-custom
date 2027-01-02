-- Grimorio Estelar - Viento
Duel.LoadScript("grimorio_util.lua")
local s,id=GetID()
local G=Grimorio
local eff={}
local function f(c,e) return c:IsSpellTrap() and c:IsAbleToHand() end
eff.category=CATEGORY_TOHAND
eff.property=EFFECT_FLAG_CARD_TARGET
eff.chkc=function(e,tp,c) return c:IsLocation(LOCATION_ONFIELD) and f(c,e) end
eff.tg=function(e,tp,chk)
	local exc=e:GetHandler()
	if chk==0 then return Duel.IsExistingTarget(f,tp,LOCATION_ONFIELD,LOCATION_ONFIELD,1,exc,e) end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_RTOHAND)
	local g=Duel.SelectTarget(tp,f,tp,LOCATION_ONFIELD,LOCATION_ONFIELD,1,1,exc,e)
	Duel.SetOperationInfo(0,CATEGORY_TOHAND,g,1,0,0)
end
eff.op=function(e,tp)
	local tc=Duel.GetFirstTarget()
	if tc and tc:IsRelateToEffect(e) then Duel.SendtoHand(tc,nil,REASON_EFFECT) end
end
function s.initial_effect(c)
	G.ModeSpell(c,G.C(10),eff)
end
