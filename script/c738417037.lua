-- Dragón Digital Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	R.synchro(c)
	local p=R.eff(c,id,nil,EFFECT_TYPE_SINGLE,EFFECT_PIERCE)
	c:RegisterEffect(p)
	local e=R.eff(c,id,0,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_BATTLE_DESTROYING,nil,CATEGORY_DAMAGE,aux.bdcon,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		local bc=e:GetHandler():GetBattleTarget()
		if chk==0 then return bc and bc:GetBaseAttack()>0 end
		Duel.SetTargetPlayer(1-tp)
		Duel.SetTargetParam(math.floor(bc:GetBaseAttack()/2))
		Duel.SetOperationInfo(0,CATEGORY_DAMAGE,nil,0,1-tp,math.floor(bc:GetBaseAttack()/2))
	end,function(e) local p,d=Duel.GetChainInfo(0,CHAININFO_TARGET_PLAYER,CHAININFO_TARGET_PARAM) Duel.Damage(p,d,REASON_EFFECT) end,EFFECT_FLAG_PLAYER_TARGET)
	R.reg(c,e,1)
end
s.listed_series={0x7c3}
