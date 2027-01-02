-- Emergencia Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	local f=function(tc,tp) return R.isS(tc) and tc:IsPreviousControler(tp) and tc:IsReason(REASON_BATTLE) end
	local e=R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_DESTROYED,nil,CATEGORY_DRAW,function(e,tp,eg) return eg:IsExists(f,1,nil,tp) end,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsPlayerCanDraw(tp,1) end
		Duel.SetOperationInfo(0,CATEGORY_DRAW,nil,0,tp,1)
	end,function(e,tp) Duel.Draw(tp,1,REASON_EFFECT) R.charge(tp,1,R.isC) end,EFFECT_FLAG_DAMAGE_STEP)
	e:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH) c:RegisterEffect(e)
end
s.listed_series={0x7c3}
