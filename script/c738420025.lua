-- Grimorio Estelar - Tierra
Duel.LoadScript("grimorio_util.lua")
local s,id=GetID()
local G=Grimorio
local eff={}
local function f(c,e) return G.IsLiaFaceup(c) end
eff.category=CATEGORY_ATKCHANGE
eff.property=EFFECT_FLAG_CARD_TARGET
eff.chkc=function(e,tp,c) return c:IsLocation(LOCATION_ONFIELD) and f(c,e) end
eff.tg=function(e,tp,chk)
	local exc=e:GetHandler()
	if chk==0 then return Duel.IsExistingTarget(f,tp,LOCATION_MZONE,0,1,exc,e) end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
	local g=Duel.SelectTarget(tp,f,tp,LOCATION_MZONE,0,1,1,exc,e)
	Duel.SetOperationInfo(0,CATEGORY_ATKCHANGE,g,1,0,0)
end
eff.op=function(e,tp)
	local tc=Duel.GetFirstTarget()
	if tc and tc:IsRelateToEffect(e) then if tc:IsFaceup() then tc:UpdateAttack(800,RESETS_STANDARD_PHASE_END,e:GetHandler()) end end
end
function s.initial_effect(c)
	G.ModeSpell(c,G.C(26),eff)
end
