-- Seraph Choir Archangel Uriel, the Fire of God
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.synchro(c)
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,SC.SET),1,99)
	local f=function(c,a) return c:IsFaceup() and c:GetAttack()<a end
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetCategory(CATEGORY_DESTROY)
	e:SetType(EFFECT_TYPE_IGNITION)
	e:SetRange(LOCATION_MZONE)
	e:SetProperty(EFFECT_FLAG_CARD_TARGET)
	e:SetCountLimit(1)
	e:SetCost(function(e,tp,eg,ep,ev,re,r,rp,chk)
		local c=e:GetHandler()
		if chk==0 then return c:GetAttackAnnouncedCount()==0 end
		SC.give(c,c,EFFECT_CANNOT_ATTACK_ANNOUNCE,nil,RESET_PHASE+PHASE_END)
	end)
	e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		local a=e:GetHandler():GetAttack()
		if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and f(chkc,a) end
		if chk==0 then return Duel.IsExistingTarget(f,tp,0,LOCATION_MZONE,1,nil,a) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
		local g=Duel.SelectTarget(tp,f,tp,0,LOCATION_MZONE,1,1,nil,a)
		Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,1,0,0)
	end)
	e:SetOperation(function(e)
		local tc=Duel.GetFirstTarget()
		if tc:IsRelateToEffect(e) then Duel.Destroy(tc,REASON_EFFECT) end
	end)
	c:RegisterEffect(e)
	SC.castigo(c,id,function(e,tp,rc,p) Duel.Damage(p,math.min(1000,math.max(rc:GetAttack(),0)),REASON_EFFECT) end)
	SC.flush()
end
s.listed_series={SC.SET}
