-- Grimorio Estelar - Llama
Duel.LoadScript("grimorio_util.lua")
local s,id=GetID()
local G=Grimorio
local eff={}
local function f(c,e) return c:IsMonster() and c:IsFaceup() and c:IsAttackBelow(2000) end
eff.category=CATEGORY_DESTROY
eff.property=EFFECT_FLAG_CARD_TARGET
eff.chkc=function(e,tp,c) return c:IsLocation(LOCATION_ONFIELD) and f(c,e) end
eff.tg=function(e,tp,chk)
	local exc=e:GetHandler()
	if chk==0 then return Duel.IsExistingTarget(f,tp,0,LOCATION_MZONE,1,exc,e) end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
	local g=Duel.SelectTarget(tp,f,tp,0,LOCATION_MZONE,1,1,exc,e)
	Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,1,0,0)
end
eff.op=function(e,tp)
	local tc=Duel.GetFirstTarget()
	if tc and tc:IsRelateToEffect(e) then if tc:IsFaceup() and tc:IsAttackBelow(2000) then Duel.Destroy(tc,REASON_EFFECT) end end
end
function s.initial_effect(c)
	G.ModeSpell(c,G.C(7),eff)
end
