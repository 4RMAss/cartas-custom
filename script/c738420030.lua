-- Grimorio Estelar - Tiempo
Duel.LoadScript("grimorio_util.lua")
local s,id=GetID()
local G=Grimorio
local eff={}
local function f(c,e) return c:IsAbleToRemove() end
eff.category=CATEGORY_REMOVE
eff.property=EFFECT_FLAG_CARD_TARGET
eff.chkc=function(e,tp,c) return c:IsLocation(LOCATION_GRAVE) and f(c,e) end
eff.tg=function(e,tp,chk)
	local exc=e:GetHandler()
	if chk==0 then return Duel.IsExistingTarget(f,tp,0,LOCATION_GRAVE,1,exc,e) end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_REMOVE)
	local g=Duel.SelectTarget(tp,f,tp,0,LOCATION_GRAVE,1,1,exc,e)
	Duel.SetOperationInfo(0,CATEGORY_REMOVE,g,1,0,0)
end
eff.op=function(e,tp)
	local tc=Duel.GetFirstTarget()
	if tc and tc:IsRelateToEffect(e) then Duel.Remove(tc,POS_FACEUP,REASON_EFFECT) end
end
function s.initial_effect(c)
	G.ModeSpell(c,G.C(33),eff)
end
