-- Seraph Choir Castiel, the Shield of Heaven
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.synchro(c)
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,SC.SET),1,99)
	SC.require(c,SC.arch)
	local f=function(c) return SC.mon(c) and c:IsType(TYPE_SYNCHRO) and c:IsAbleToRemoveAsCost() end
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetCategory(CATEGORY_DISABLE)
	e:SetType(EFFECT_TYPE_QUICK_O)
	e:SetCode(EVENT_CHAINING)
	e:SetRange(LOCATION_MZONE)
	e:SetCountLimit(1)
	e:SetCondition(function(e,tp,eg,ep,ev,re,r,rp)
		if rp==tp or not Duel.IsChainDisablable(ev) then return false end
		local ex,tg=Duel.GetOperationInfo(ev,CATEGORY_DESTROY)
		return ex and tg and tg:IsExists(function(c) return c:IsControler(tp) and c:IsOnField() end,1,nil)
	end)
	e:SetCost(function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return SC.has(tp,f,LOCATION_GRAVE,nil) end
		Duel.Remove(SC.pick(tp,HINTMSG_REMOVE,f,LOCATION_GRAVE,0,nil),POS_FACEUP,REASON_COST)
	end)
	e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return true end Duel.SetOperationInfo(0,CATEGORY_DISABLE,eg,1,0,0) end)
	e:SetOperation(function(e,tp,eg,ep,ev) Duel.NegateEffect(ev) end)
	c:RegisterEffect(e)
	
local f=function(tc) return tc:IsSetCard(SC.SET) and tc:IsType(TYPE_TRAP) and tc:IsAbleToHand() end
 local a=Effect.CreateEffect(c)
 a:SetType(EFFECT_TYPE_IGNITION)
 a:SetRange(LOCATION_MZONE)
 a:SetCategory(CATEGORY_TOHAND)
 a:SetCountLimit(1,{id,1})
 a:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
  if chk==0 then return Duel.IsExistingMatchingCard(f,tp,LOCATION_GRAVE,0,1,nil) end
  Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_GRAVE)
 end)
 a:SetOperation(function(e,tp)
  Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND)
  local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(f),tp,LOCATION_GRAVE,0,1,1,nil)
  if #g>0 then Duel.SendtoHand(g,nil,REASON_EFFECT) Duel.ConfirmCards(1-tp,g) end
 end)
 c:RegisterEffect(a)
	SC.castigo_max(c,id,function(e,tp,rc,p)
		local code=rc and rc:GetCode()
		local atk=rc and math.max(rc:GetAttack(),0) or 0
		if rc then Duel.Destroy(rc,REASON_EFFECT) end
	end)
	SC.flush()
end
s.listed_series={SC.SET}
