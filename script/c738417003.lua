-- Centinela Neural Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	R.synchro(c)
	c:EnableCounterPermit(R.CT)
	c:SetCounterLimit(R.CT,5)
	R.onsyn(c,id,0,1,CATEGORY_COUNTER,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return true end end,function(e) local h=e:GetHandler() if h:IsRelateToEffect(e) and h:IsFaceup() then h:AddCounter(R.CT,2) end end)
	local q=R.eff(c,id,1,EFFECT_TYPE_QUICK_O,EVENT_FREE_CHAIN,LOCATION_MZONE,nil,nil,R.pay(1),function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsControler(tp) and chkc:IsLocation(LOCATION_MZONE) and R.fmon(chkc) end
		if chk==0 then return Duel.IsExistingTarget(R.fmon,tp,LOCATION_MZONE,0,1,nil) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
		Duel.SelectTarget(tp,R.fmon,tp,LOCATION_MZONE,0,1,1,nil)
	end,function(e,tp)
		local tc=Duel.GetFirstTarget()
		if tc and tc:IsRelateToEffect(e) and tc:IsFaceup() then
			R.temp(e:GetHandler(),tc,EFFECT_INDESTRUCTABLE_BATTLE,1,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+Duel.GetCurrentPhase())
			R.temp(e:GetHandler(),tc,EFFECT_INDESTRUCTABLE_EFFECT,1,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+Duel.GetCurrentPhase())
		end
	end,EFFECT_FLAG_CARD_TARGET)
	R.reg(c,q,2)
	local b=R.eff(c,id,2,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_BATTLE_DESTROYING,nil,CATEGORY_TOHAND,aux.bdcon,nil,R.thtg(R.isS,LOCATION_GRAVE),R.thop(R.isS,LOCATION_GRAVE))
	R.reg(c,b,3)
end
s.listed_series={0x7c3}
