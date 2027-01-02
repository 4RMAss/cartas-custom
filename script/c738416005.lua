-- Testamentum David, el Pastor
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	R.onsum(c,id,0,0,CATEGORY_SPECIAL_SUMMON,R.sptg(R.lv4,LOCATION_HAND),R.spop(R.lv4,LOCATION_HAND),false)
	local e=R.mat(c,EFFECT_UPDATE_ATTACK,1000)
	e:SetCondition(function(e)
		local c=e:GetHandler()
		local bc=c:GetBattleTarget()
		return Duel.GetCurrentPhase()==PHASE_DAMAGE_CAL and bc and bc:IsFaceup() and bc:GetAttack()>c:GetAttack()
	end)
end
s.listed_series={0x7b2}
