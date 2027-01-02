-- Seraph Choir Michael, the Sword of Heaven
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.synchro(c)
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,SC.SET),2,99)
	SC.require(c,SC.arch)
	local e=SC.trig(c,id,EVENT_BATTLE_DESTROYING,function(e,tp,eg,ep,ev,re,r,rp)
		return aux.bdocon(e,tp,eg,ep,ev,re,r,rp) and e:GetHandler():CanChainAttack()
	end,nil,function(e) if e:GetHandler():IsRelateToBattle() then Duel.ChainAttack() end end)
	e:SetProperty(0)
	e:SetCountLimit(1)
	
local a=Effect.CreateEffect(c)
 a:SetCategory(CATEGORY_NEGATE+CATEGORY_DESTROY)
 a:SetType(EFFECT_TYPE_QUICK_O)
 a:SetCode(EVENT_CHAINING)
 a:SetRange(LOCATION_MZONE)
 a:SetCountLimit(1,{id,1})
 a:SetCondition(function(e,tp,eg,ep,ev,re,r,rp) return rp~=tp and Duel.IsChainNegatable(ev) end)
 a:SetCost(function(e,tp,eg,ep,ev,re,r,rp,chk)
  if chk==0 then return Duel.IsExistingMatchingCard(Card.IsAbleToRemoveAsCost,tp,LOCATION_GRAVE,0,1,nil) end
  Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_REMOVE)
  Duel.Remove(Duel.SelectMatchingCard(tp,Card.IsAbleToRemoveAsCost,tp,LOCATION_GRAVE,0,1,1,nil),POS_FACEUP,REASON_COST)
 end)
 a:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
  if chk==0 then return true end
  Duel.SetOperationInfo(0,CATEGORY_NEGATE,eg,1,0,0)
 end)
 a:SetOperation(function(e,tp,eg,ep,ev,re)
  if Duel.NegateActivation(ev) and re:GetHandler():IsRelateToEffect(re) then Duel.Destroy(re:GetHandler(),REASON_EFFECT) end
 end)
 c:RegisterEffect(a)
	SC.castigo_max(c,id,function(e,tp,rc,p)
		local code=rc and rc:GetCode()
		local atk=rc and math.max(rc:GetAttack(),0) or 0
		if rc then Duel.Destroy(rc,REASON_EFFECT) end
		Duel.Damage(p,math.min(1000,atk//2),REASON_EFFECT)
	end)
	SC.flush()
end
s.listed_series={SC.SET}
