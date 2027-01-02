-- Depurador Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	R.synchro(c)
	local e=R.eff(c,id,0,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_BATTLE_START,nil,CATEGORY_DESTROY,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
        if chk==0 then return Duel.IsExistingMatchingCard(Card.IsDiscardable,tp,LOCATION_HAND,0,1,nil) end
        Duel.DiscardHand(tp,Card.IsDiscardable,1,1,REASON_COST+REASON_DISCARD)
    end,function(e,tp,eg,ep,ev,re,r,rp,chk)
		local bc=e:GetHandler():GetBattleTarget()
		if chk==0 then return bc and bc:IsSummonType(SUMMON_TYPE_SPECIAL) end
		Duel.SetOperationInfo(0,CATEGORY_DESTROY,bc,1,0,0)
	end,function(e) local bc=e:GetHandler():GetBattleTarget() if bc and bc:IsRelateToBattle() then Duel.Destroy(bc,REASON_EFFECT) end end)
	R.reg(c,e,1)
end
s.listed_series={0x7c3}
