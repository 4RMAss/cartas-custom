-- Seraph Choir Samael, the Morningstar
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.synchro(c)
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,SC.SET),2,99)
	SC.require(c,function(c) return c:IsCode(99500053,99500054) and (c:IsFaceup() or c:IsLocation(LOCATION_GRAVE)) end)
	SC.trig(c,id,EVENT_SPSUMMON_SUCCESS,function(e) return e:GetHandler():IsSummonType(SUMMON_TYPE_SYNCHRO) end,
	function(e,tp,eg,ep,ev,re,r,rp,chk)
		local g=Duel.GetMatchingGroup(Card.IsSpellTrap,tp,0,LOCATION_ONFIELD,nil)
		if chk==0 then return #g>0 end
		Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,#g,0,0)
	end,function(e,tp)
		local c=e:GetHandler()
		Duel.Destroy(Duel.GetMatchingGroup(Card.IsSpellTrap,tp,0,LOCATION_ONFIELD,nil),REASON_EFFECT)
		if c:IsRelateToEffect(e) and c:IsFaceup() then SC.give(c,c,EFFECT_CANNOT_ATTACK,nil,RESET_PHASE+PHASE_END) end
	end)
local a=Effect.CreateEffect(c)
 a:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
 a:SetCode(EFFECT_DESTROY_REPLACE)
 a:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
 a:SetRange(LOCATION_MZONE)
 a:SetCountLimit(1,{id,1})
 local f=function(tc) return SC.mon(tc) and tc:IsAbleToRemove() end
 a:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
  if chk==0 then return c:IsReason(REASON_EFFECT) and not c:IsReason(REASON_REPLACE) and rp~=tp and Duel.IsExistingMatchingCard(f,tp,LOCATION_GRAVE,0,1,nil) end
  if not Duel.SelectEffectYesNo(tp,c,96) then return false end
  Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_REMOVE)
  return Duel.Remove(Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(f),tp,LOCATION_GRAVE,0,1,1,nil),POS_FACEUP,REASON_EFFECT)>0
 end)
 c:RegisterEffect(a)
	SC.castigo_max(c,id,function(e,tp,rc,p)
		local code=rc and rc:GetCode()
		local atk=rc and math.max(rc:GetAttack(),0) or 0
		if rc then Duel.Remove(rc,POS_FACEUP,REASON_EFFECT) end
		Duel.Damage(p,1000,REASON_EFFECT)
	end)
	SC.flush()
end
s.listed_series={SC.SET}
