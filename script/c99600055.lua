-- Oathfallen Lucifer, the First to Fall
Duel.LoadScript("oathfallen_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	c:EnableReviveLimit()
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,OC.SET),2,99)
	OC.require(c,function(c) return c:IsCode(99600052,99600053) and (c:IsFaceup() or c:IsLocation(LOCATION_GRAVE)) end)
	local e=OC.trig(c,id,EVENT_SPSUMMON_SUCCESS,OC.sync,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.GetFieldGroupCount(tp,0,LOCATION_MZONE)>0 end end,function(e,tp)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
		local g=Duel.SelectMatchingCard(tp,aux.TRUE,tp,0,LOCATION_MZONE,1,2,nil)
		if #g>0 then Duel.HintSelection(g) Duel.Destroy(g,REASON_EFFECT) end
		local c=e:GetHandler()
		if c:IsRelateToEffect(e) and c:IsFaceup() then OC.give(c,c,EFFECT_CANNOT_ATTACK,nil,RESET_PHASE+PHASE_END) end
	end)
	local d=Effect.CreateEffect(c)
	d:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
	d:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
	d:SetRange(LOCATION_MZONE)
	d:SetCode(EFFECT_DESTROY_REPLACE)
	d:SetCountLimit(1)
	d:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
		local c=e:GetHandler()
		if chk==0 then return c:IsReason(REASON_EFFECT) and not c:IsReason(REASON_REPLACE) and c:GetReasonPlayer()==1-tp and Duel.IsCanRemoveCounter(tp,1,0,OC.CT,2,REASON_COST) end
		if Duel.SelectEffectYesNo(tp,c,96) then Duel.RemoveCounter(tp,1,0,OC.CT,2,REASON_COST) return true end
		return false
	end)
	c:RegisterEffect(d)
	local f=Effect.CreateEffect(c)
	f:SetDescription(aux.Stringid(id,1))
	f:SetType(EFFECT_TYPE_IGNITION)
	f:SetRange(LOCATION_MZONE)
	f:SetCountLimit(1,id,EFFECT_COUNT_CODE_DUEL)
	local function all() return Duel.GetMatchingGroup(function(c) return c:GetCounter(OC.CT)>0 end,0,LOCATION_ONFIELD,LOCATION_ONFIELD,nil) end
	f:SetCost(function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return #all()>0 end
		local n=0
		for tc in all():Iter() do local k=tc:GetCounter(OC.CT) if tc:RemoveCounter(tp,OC.CT,k,REASON_COST) then n=n+k end end
		e:SetLabel(n)
	end)
	f:SetOperation(function(e,tp) Duel.SetLP(1-tp,math.max(Duel.GetLP(1-tp)-math.min(e:GetLabel()*200,3000),0)) end)
	c:RegisterEffect(f)
	local function a(c,e,tp) return c:IsSetCard(OC.ARCH) and c:IsMonster() and c:IsCanBeSpecialSummoned(e,0,tp,false,false) end
	OC.trig(c,id,EVENT_DESTROYED,nil,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and OC.has(tp,a,LOCATION_GRAVE,nil,e,tp) end end,function(e,tp)
		if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end
		local g=OC.pick(tp,HINTMSG_SPSUMMON,a,LOCATION_GRAVE,0,nil,e,tp)
		if #g>0 then Duel.SpecialSummon(g,0,tp,tp,false,false,POS_FACEUP) end
	end)
	OC.flush()
end
s.listed_series={OC.SET}
s.counter_list={OC.CT}
s.counter_place_list={OC.CT}
