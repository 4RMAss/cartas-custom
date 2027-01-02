-- Testamentum El Mar Rojo
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	local a=R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_ATTACK_ANNOUNCE,nil,CATEGORY_TOHAND,function(e,tp) return Duel.GetAttacker():IsControler(1-tp) and R.has(tp,R.fmon) end,nil,nil,function(e,tp)
		local tc=Duel.GetAttacker()
		if not Duel.NegateAttack() then return end
		if tc and tc:IsRelateToBattle() and R.hasnamed(tp,R.MOISES) and tc:IsAbleToHand() and Duel.SelectYesNo(tp,aux.Stringid(id,0)) then
			Duel.SendtoHand(tc,nil,REASON_EFFECT)
		end
		Duel.SkipPhase(Duel.GetTurnPlayer(),PHASE_BATTLE,RESET_PHASE+PHASE_BATTLE_STEP,1)
	end)
	a:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH)
	c:RegisterEffect(a)
end
s.listed_series={0x7b2}
