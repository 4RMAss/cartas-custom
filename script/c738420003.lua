-- Grimorio Estelar - Escarcha
Duel.LoadScript("grimorio_util.lua")
local s,id=GetID()
local G=Grimorio
local eff={}
local function f(c,e) return c:IsLocation(LOCATION_MZONE) and c:IsPosition(POS_FACEUP_ATTACK) and c:IsCanChangePosition() end
eff.category=CATEGORY_POSITION
eff.property=EFFECT_FLAG_CARD_TARGET
eff.chkc=function(e,tp,c) return c:IsLocation(LOCATION_ONFIELD) and f(c,e) end
eff.tg=function(e,tp,chk)
	local exc=e:GetHandler()
	if chk==0 then return Duel.IsExistingTarget(f,tp,LOCATION_MZONE,LOCATION_MZONE,1,exc,e) end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_POSCHANGE)
	local g=Duel.SelectTarget(tp,f,tp,LOCATION_MZONE,LOCATION_MZONE,1,1,exc,e)
	Duel.SetOperationInfo(0,CATEGORY_POSITION,g,1,0,0)
end
eff.op=function(e,tp)
	local tc=Duel.GetFirstTarget()
	if tc and tc:IsRelateToEffect(e) then if tc:IsPosition(POS_FACEUP_ATTACK) then Duel.ChangePosition(tc,POS_FACEUP_DEFENSE) end end
end
function s.initial_effect(c)
	G.ModeSpell(c,G.C(8),eff)
end
