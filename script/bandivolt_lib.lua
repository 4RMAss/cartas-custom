-- Funciones compartidas del arquetipo Bandivolt
if BandivoltLib then return end
BandivoltLib={}
local R=BandivoltLib
local SET,MASK,CT=0x7a1,0x17a1,0x7a1

function R.isr(c,fc,st,tp) return c:IsSetCard(SET,fc,st,tp) end
function R.ism(c,fc,st,tp) return c:IsSetCard(MASK,fc,st,tp) end
function R.isfus(c,fc,st,tp) return c:IsSetCard(SET,fc,st,tp) and c:IsType(TYPE_FUSION,fc,st,tp) end
function R.code(code) return function(c,fc,st,tp) return c:IsSummonCode(fc,st,tp,code) end end
function R.ismask(c) return c:IsSetCard(MASK) end
function R.isray(c) return c:IsCode(738415013) end
function R.weak(c) return c:IsFaceup() and c:IsAttackBelow(2000) end
local function sentcon(e) return e:GetHandler():IsReason(REASON_EFFECT) end

local function trigger(c,id,str,count,code,cat,tg,op,con)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,str))
	e:SetCategory(cat)
	e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O)
	e:SetProperty(EFFECT_FLAG_DELAY)
	e:SetCode(code)
	e:SetCountLimit(1,{id,count})
	if con then e:SetCondition(con) end
	e:SetTarget(tg)
	e:SetOperation(op)
	c:RegisterEffect(e)
	return e
end
function R.sent(c,id,str,count,cat,tg,op) trigger(c,id,str,count,EVENT_TO_GRAVE,cat,tg,op,sentcon) end
function R.onsummon(c,id,str,cat,tg,op)
	local e=trigger(c,id,str,0,EVENT_SUMMON_SUCCESS,cat,tg,op)
	local e2=e:Clone()
	e2:SetCode(EVENT_SPSUMMON_SUCCESS)
	c:RegisterEffect(e2)
end
function R.onfusion(c,id,str,cat,tg,op)
	trigger(c,id,str,0,EVENT_SPSUMMON_SUCCESS,cat,tg,op,function(e) return e:GetHandler():IsFusionSummoned() end)
end

function R.milltg(n) return function(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsPlayerCanDiscardDeck(tp,n) end
	Duel.SetOperationInfo(0,CATEGORY_DECKDES,nil,0,tp,n)
end end
function R.millop(n) return function(e,tp) Duel.DiscardDeck(tp,n,REASON_EFFECT) end end

local function addfilter(c,f) return c:IsSetCard(SET) and f(c) and c:IsAbleToHand() end
function R.addtg(f,loc) return function(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(addfilter,tp,loc,0,1,nil,f) end
	Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,loc)
end end
function R.addop(f,loc) return function(e,tp)
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND)
	local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(addfilter),tp,loc,0,1,1,nil,f)
	if #g>0 then
		Duel.SendtoHand(g,nil,REASON_EFFECT)
		Duel.ConfirmCards(1-tp,g)
	end
end end

function R.selftg(e,tp,eg,ep,ev,re,r,rp,chk)
	local c=e:GetHandler()
	if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and c:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP_DEFENSE) end
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,c,1,0,0)
end
function R.selfop(e,tp)
	local c=e:GetHandler()
	if c:IsRelateToEffect(e) and Duel.SpecialSummon(c,0,tp,tp,false,false,POS_FACEUP_DEFENSE)>0 then
		local e1=Effect.CreateEffect(c)
		e1:SetDescription(3300)
		e1:SetType(EFFECT_TYPE_SINGLE)
		e1:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_CLIENT_HINT)
		e1:SetCode(EFFECT_LEAVE_FIELD_REDIRECT)
		e1:SetReset(RESET_EVENT|RESETS_REDIRECT)
		e1:SetValue(LOCATION_REMOVED)
		c:RegisterEffect(e1,true)
	end
end

local function pick(f,tp,loc,msg)
	Duel.Hint(HINT_SELECTMSG,tp,msg)
	local g=Duel.SelectMatchingCard(tp,f,tp,0,loc,1,1,nil)
	if #g>0 then Duel.HintSelection(g,true) end
	return g
end
function R.destg(f,loc) return function(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(f,tp,0,loc,1,nil) end
	Duel.SetOperationInfo(0,CATEGORY_DESTROY,Duel.GetMatchingGroup(f,tp,0,loc,nil),1,0,0)
end end
function R.desop(f,loc) return function(e,tp)
	local g=pick(f,tp,loc,HINTMSG_DESTROY)
	if #g>0 then Duel.Destroy(g,REASON_EFFECT) end
end end

local function canflip(c) return c:IsFaceup() and c:IsCanTurnSet() end
function R.settg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(canflip,tp,0,LOCATION_MZONE,1,nil) end
	Duel.SetOperationInfo(0,CATEGORY_POSITION,nil,1,1-tp,LOCATION_MZONE)
end
function R.setop(e,tp)
	local g=pick(canflip,tp,LOCATION_MZONE,HINTMSG_POSCHANGE)
	if #g>0 then Duel.ChangePosition(g,POS_FACEDOWN_DEFENSE) end
end

function R.bouncetg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(Card.IsAbleToHand,tp,0,LOCATION_MZONE,1,nil) end
	Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,1-tp,LOCATION_MZONE)
end
function R.bounceany(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(Card.IsAbleToHand,tp,0,LOCATION_ONFIELD,1,nil) end
	Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,1-tp,LOCATION_ONFIELD)
end
function R.bounceop(e,tp)
	local loc=(e:GetHandler():IsType(TYPE_TRAP)) and LOCATION_MZONE or LOCATION_ONFIELD
	local g=pick(Card.IsAbleToHand,tp,loc,HINTMSG_RTOHAND)
	if #g>0 then Duel.SendtoHand(g,nil,REASON_EFFECT) end
end

-- Máscaras: desde el Cementerio dan 1 contador a una Fusión y vuelven al Deck
local function ctfilter(c) return c:IsFaceup() and c:IsSetCard(SET) and c:IsType(TYPE_FUSION) and c:IsCanAddCounter(CT,1) end
function R.maskgy(c,id,str)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,str))
	e:SetCategory(CATEGORY_COUNTER+CATEGORY_TODECK)
	e:SetType(EFFECT_TYPE_IGNITION)
	e:SetRange(LOCATION_GRAVE)
	e:SetCountLimit(1,{id,9})
	e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return e:GetHandler():IsAbleToDeck() and Duel.IsExistingMatchingCard(ctfilter,tp,LOCATION_MZONE,0,1,nil) end
		Duel.SetOperationInfo(0,CATEGORY_TODECK,e:GetHandler(),1,0,0)
	end)
	e:SetOperation(function(e,tp)
		local h=e:GetHandler()
		if not h:IsRelateToEffect(e) then return end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
		local tc=Duel.SelectMatchingCard(tp,ctfilter,tp,LOCATION_MZONE,0,1,1,nil):GetFirst()
		if tc and Duel.SendtoDeck(h,nil,SEQ_DECKSHUFFLE,REASON_EFFECT)>0 then
			tc:AddCounter(CT,1)
		end
	end)
	c:RegisterEffect(e)
end

function R.handss(c,id,str,count,con)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,str))
	e:SetCategory(CATEGORY_SPECIAL_SUMMON)
	e:SetType(EFFECT_TYPE_IGNITION)
	e:SetRange(LOCATION_HAND)
	e:SetCountLimit(1,{id,count})
	e:SetCondition(con)
	e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
		local h=e:GetHandler()
		if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and h:IsCanBeSpecialSummoned(e,0,tp,false,false) end
		Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,h,1,0,0)
	end)
	e:SetOperation(function(e,tp)
		local h=e:GetHandler()
		if h:IsRelateToEffect(e) then Duel.SpecialSummon(h,0,tp,tp,false,false,POS_FACEUP) end
	end)
	c:RegisterEffect(e)
end
local function faceupr(c) return c:IsFaceup() and c:IsSetCard(SET) end
function R.cococon(e,tp) return Duel.GetFieldGroupCount(tp,LOCATION_MZONE,0)==0 or Duel.IsExistingMatchingCard(faceupr,tp,LOCATION_MZONE,0,1,nil) end
function R.crunchcon(e,tp) return Duel.IsExistingMatchingCard(Card.IsSetCard,tp,LOCATION_GRAVE,0,2,nil,SET) end

local function sendf(c) return c:IsSetCard(SET) and c:IsAbleToGrave() end
function R.tiny(c,id,str,count)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,str))
	e:SetCategory(CATEGORY_SPECIAL_SUMMON+CATEGORY_TOGRAVE)
	e:SetType(EFFECT_TYPE_IGNITION)
	e:SetRange(LOCATION_HAND)
	e:SetCountLimit(1,{id,count})
	e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
		local h=e:GetHandler()
		if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and h:IsCanBeSpecialSummoned(e,0,tp,false,false)
			and Duel.IsExistingMatchingCard(sendf,tp,LOCATION_HAND,0,1,h) end
		Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,h,1,0,0)
		Duel.SetOperationInfo(0,CATEGORY_TOGRAVE,nil,1,tp,LOCATION_HAND)
	end)
	e:SetOperation(function(e,tp)
		local h=e:GetHandler()
		if not h:IsRelateToEffect(e) or Duel.SpecialSummon(h,0,tp,tp,false,false,POS_FACEUP)==0 then return end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TOGRAVE)
		local g=Duel.SelectMatchingCard(tp,sendf,tp,LOCATION_HAND,0,1,1,nil)
		if #g>0 then Duel.BreakEffect() Duel.SendtoGrave(g,REASON_EFFECT) end
	end)
	c:RegisterEffect(e)
end

function R.drawtg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsPlayerCanDraw(tp,1) end
	Duel.SetOperationInfo(0,CATEGORY_DRAW,nil,0,tp,1)
end
function R.drawop(e,tp)
	if Duel.Draw(tp,1,REASON_EFFECT)==0 then return end
	Duel.ShuffleHand(tp)
	Duel.BreakEffect()
	Duel.DiscardHand(tp,nil,1,1,REASON_EFFECT+REASON_DISCARD)
end
R.draw1tg=R.drawtg
function R.draw1op(e,tp) Duel.Draw(tp,1,REASON_EFFECT) end

local function settrapf(c) return c:IsSetCard(SET) and c:IsTrap() and c:IsSSetable() end
function R.settraptg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(settrapf,tp,LOCATION_GRAVE,0,1,nil) end
end
function R.settrapop(e,tp)
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SET)
	local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(settrapf),tp,LOCATION_GRAVE,0,1,1,nil)
	if #g>0 then Duel.SSet(tp,g) end
end

local function revf(c,e,tp) return c:IsSetCard(SET) and c:IsLevelBelow(4) and not c:IsCode(738415010)
	and c:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP_DEFENSE) end
function R.revtg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and Duel.IsExistingMatchingCard(revf,tp,LOCATION_GRAVE,0,1,nil,e,tp) end
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_GRAVE)
end
function R.revop(e,tp)
	if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
	local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(revf),tp,LOCATION_GRAVE,0,1,1,nil,e,tp)
	if #g>0 then Duel.SpecialSummon(g,0,tp,tp,false,false,POS_FACEUP_DEFENSE) end
end

-- Mágicas / Trampas
function R.act(c,id,cat,tg,op)
	local e=Effect.CreateEffect(c)
	e:SetCategory(cat)
	e:SetType(EFFECT_TYPE_ACTIVATE)
	e:SetCode(EVENT_FREE_CHAIN)
	e:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH)
	e:SetTarget(tg)
	e:SetOperation(op)
	c:RegisterEffect(e)
	return e
end
function R.tntop(e,tp)
	if Duel.DiscardDeck(tp,3,REASON_EFFECT)>0 and Duel.GetOperatedGroup():IsExists(Card.IsSetCard,1,nil,SET) then
		Duel.BreakEffect()
		Duel.Draw(tp,1,REASON_EFFECT)
	end
end
function R.mysteryop(e,tp)
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND)
	local g=Duel.SelectMatchingCard(tp,addfilter,tp,LOCATION_DECK,0,1,1,nil,Card.IsMonster)
	if #g>0 and Duel.SendtoHand(g,nil,REASON_EFFECT)>0 then
		Duel.ConfirmCards(1-tp,g)
		Duel.ShuffleDeck(tp)
		Duel.BreakEffect()
		Duel.DiscardDeck(tp,1,REASON_EFFECT)
	end
end
local function warpf(c) return c:IsSetCard(SET) and c:IsAbleToDeck() end
function R.warp(c,id)
	local e=R.act(c,id,CATEGORY_TODECK+CATEGORY_DRAW,function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return false end
		if chk==0 then return Duel.IsPlayerCanDraw(tp,1) and Duel.IsExistingTarget(warpf,tp,LOCATION_GRAVE,0,3,nil) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TODECK)
		local g=Duel.SelectTarget(tp,warpf,tp,LOCATION_GRAVE,0,3,5,nil)
		Duel.SetOperationInfo(0,CATEGORY_TODECK,g,#g,0,0)
	end,function(e,tp)
		local g=Duel.GetTargetCards(e)
		if #g>0 and Duel.SendtoDeck(g,nil,SEQ_DECKSHUFFLE,REASON_EFFECT)>0 then
			Duel.BreakEffect()
			Duel.Draw(tp,1,REASON_EFFECT)
		end
	end)
	e:SetProperty(EFFECT_FLAG_CARD_TARGET)
end
function R.fruit(c,id)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetCategory(CATEGORY_COUNTER+CATEGORY_ATKCHANGE)
	e:SetType(EFFECT_TYPE_ACTIVATE)
	e:SetCode(EVENT_FREE_CHAIN)
	e:SetProperty(EFFECT_FLAG_CARD_TARGET+EFFECT_FLAG_DAMAGE_STEP)
	e:SetCountLimit(1,id)
	e:SetCondition(aux.StatChangeDamageStepCondition)
	e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(tp) and ctfilter(chkc) end
		if chk==0 then return Duel.IsExistingTarget(ctfilter,tp,LOCATION_MZONE,0,1,nil) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
		Duel.SelectTarget(tp,ctfilter,tp,LOCATION_MZONE,0,1,1,nil)
	end)
	e:SetOperation(function(e,tp)
		local tc=Duel.GetFirstTarget()
		if tc:IsRelateToEffect(e) and tc:IsFaceup() then
			tc:AddCounter(CT,1)
			tc:UpdateAttack(500,RESET_EVENT|RESETS_STANDARD|RESET_PHASE|PHASE_END,e:GetHandler())
		end
	end)
	c:RegisterEffect(e)
	R.sent(c,id,1,1,CATEGORY_RECOVER,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return true end
		Duel.SetOperationInfo(0,CATEGORY_RECOVER,nil,0,tp,1000)
	end,function(e,tp) Duel.Recover(tp,1000,REASON_EFFECT) end)
end
function R.trap(c,id,cat,tg,op)
	local e=R.act(c,id,cat,tg,op)
	e:SetDescription(aux.Stringid(id,0))
	e:SetHintTiming(0,TIMINGS_CHECK_MONSTER_E)
	e:SetCondition(function(e,tp) return Duel.IsExistingMatchingCard(faceupr,tp,LOCATION_MZONE,0,1,nil) end)
end
function R.field(c,id)
	local e1=R.act(c,id,CATEGORY_TOHAND+CATEGORY_SEARCH,function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return true end end,
	function(e,tp)
		if not e:GetHandler():IsRelateToEffect(e) then return end
		local g=Duel.GetMatchingGroup(addfilter,tp,LOCATION_DECK,0,nil,function(x) return x:IsMonster() and x:IsLevelBelow(4) end)
		if #g>0 and Duel.SelectYesNo(tp,aux.Stringid(id,0)) then
			Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND)
			local sg=g:Select(tp,1,1,nil)
			Duel.SendtoHand(sg,nil,REASON_EFFECT)
			Duel.ConfirmCards(1-tp,sg)
		end
	end)
	local e2=Effect.CreateEffect(c)
	e2:SetType(EFFECT_TYPE_FIELD)
	e2:SetCode(EFFECT_UPDATE_ATTACK)
	e2:SetRange(LOCATION_FZONE)
	e2:SetTargetRange(LOCATION_MZONE,0)
	e2:SetTarget(aux.TargetBoolFunction(Card.IsSetCard,SET))
	e2:SetValue(300)
	c:RegisterEffect(e2)
	local e3=Effect.CreateEffect(c)
	e3:SetDescription(aux.Stringid(id,1))
	e3:SetCategory(CATEGORY_DECKDES)
	e3:SetType(EFFECT_TYPE_IGNITION)
	e3:SetRange(LOCATION_FZONE)
	e3:SetCountLimit(1)
	e3:SetTarget(R.milltg(2))
	e3:SetOperation(R.millop(2))
	c:RegisterEffect(e3)
end
local function gyf(c) return c:IsSetCard(SET) and c:IsMonster() and c:IsAbleToDeck() end
function R.evolvo(c,id)
	R.fusspell(c,id,true)
	R.sent(c,id,1,1,CATEGORY_TOHAND,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return e:GetHandler():IsAbleToHand() end
		Duel.SetOperationInfo(0,CATEGORY_TOHAND,e:GetHandler(),1,0,0)
	end,function(e,tp)
		local h=e:GetHandler()
		if h:IsRelateToEffect(e) then Duel.SendtoHand(h,nil,REASON_EFFECT) end
	end)
end

-- Fusiones: hasta 3 Contadores de Protección
function R.fusion(c,...)
	c:EnableReviveLimit()
	Fusion.AddProcMix(c,true,true,...)
	c:EnableCounterPermit(CT)
	c:SetCounterLimit(CT,3)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
	e:SetCode(EFFECT_DESTROY_REPLACE)
	e:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
	e:SetRange(LOCATION_MZONE)
	e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
		local h=e:GetHandler()
		if chk==0 then return not h:IsReason(REASON_REPLACE) and h:IsReason(REASON_BATTLE|REASON_EFFECT)
			and h:IsCanRemoveCounter(tp,CT,1,REASON_EFFECT) end
		return Duel.SelectEffectYesNo(tp,h,96)
	end)
	e:SetOperation(function(e,tp) e:GetHandler():RemoveCounter(tp,CT,1,REASON_EFFECT) end)
	c:RegisterEffect(e)
end
function R.entry(c,id,n)
	R.onfusion(c,id,0,CATEGORY_COUNTER,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return true end
		Duel.SetOperationInfo(0,CATEGORY_COUNTER,e:GetHandler(),n,0,CT)
	end,function(e,tp)
		local h=e:GetHandler()
		if not h:IsRelateToEffect(e) or h:IsFacedown() then return end
		for i=1,n do
			if h:IsCanAddCounter(CT,1) then h:AddCounter(CT,1) end
		end
	end)
end
local function single(c,code,val,con)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_SINGLE)
	e:SetCode(code)
	e:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
	e:SetRange(LOCATION_MZONE)
	if val then e:SetValue(val) end
	if con then e:SetCondition(con) end
	c:RegisterEffect(e)
end
function R.boost(c,n) single(c,EFFECT_UPDATE_ATTACK,n,function(e) return e:GetHandler():GetCounter(CT)>=3 end) end
function R.untarget(c) single(c,EFFECT_CANNOT_BE_EFFECT_TARGET,aux.tgoval,function(e) return e:GetHandler():GetCounter(CT)>0 end) end
function R.gladiator(c) single(c,EFFECT_PIERCE) single(c,EFFECT_EXTRA_ATTACK_MONSTER,1) end
function R.direct(c) single(c,EFFECT_DIRECT_ATTACK) end
function R.ign(c,id,str,cat,tg,op)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,str))
	e:SetCategory(cat)
	e:SetType(EFFECT_TYPE_IGNITION)
	e:SetRange(LOCATION_MZONE)
	e:SetCountLimit(1)
	e:SetTarget(tg)
	e:SetOperation(op)
	c:RegisterEffect(e)
	return e
end
function R.roo(c,id)
	local function f(x) return x:IsFaceup() and x:IsCanChangePosition() end
	local e=R.ign(c,id,0,CATEGORY_POSITION,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(f,tp,0,LOCATION_MZONE,1,nil) end
	end,function(e,tp)
		local g=pick(f,tp,LOCATION_MZONE,HINTMSG_POSCHANGE)
		if #g>0 then Duel.ChangePosition(g,POS_FACEUP_DEFENSE,0,POS_FACEUP_ATTACK,0) end
	end)
	e:SetType(EFFECT_TYPE_QUICK_O)
	e:SetCode(EVENT_FREE_CHAIN)
	e:SetHintTiming(0,TIMINGS_CHECK_MONSTER_E)
end
function R.burntg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return true end
	Duel.SetOperationInfo(0,CATEGORY_DAMAGE,nil,0,1-tp,800)
end
function R.burnop(e,tp) Duel.Damage(1-tp,800,REASON_EFFECT) end
function R.nuketg(e,tp,eg,ep,ev,re,r,rp,chk)
	local g=Duel.GetMatchingGroup(Card.IsSpellTrap,tp,0,LOCATION_ONFIELD,nil)
	if chk==0 then return #g>0 end
	Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,#g,0,0)
end
function R.nukeop(e,tp) Duel.Destroy(Duel.GetMatchingGroup(Card.IsSpellTrap,tp,0,LOCATION_ONFIELD,nil),REASON_EFFECT) end
function R.negate(c,id,str)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,str))
	e:SetCategory(CATEGORY_DISABLE)
	e:SetType(EFFECT_TYPE_QUICK_O)
	e:SetCode(EVENT_CHAINING)
	e:SetProperty(EFFECT_FLAG_DAMAGE_STEP+EFFECT_FLAG_DAMAGE_CAL)
	e:SetRange(LOCATION_MZONE)
	e:SetCountLimit(1)
	e:SetCondition(function(e,tp,eg,ep,ev,re,r,rp) return rp==1-tp and re:IsMonsterEffect() and Duel.IsChainDisablable(ev)
		and not e:GetHandler():IsStatus(STATUS_BATTLE_DESTROYED) end)
	e:SetCost(function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return e:GetHandler():IsCanRemoveCounter(tp,CT,1,REASON_COST) end
		e:GetHandler():RemoveCounter(tp,CT,1,REASON_COST)
	end)
	e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return true end end)
	e:SetOperation(function(e,tp,eg,ep,ev) Duel.NegateEffect(ev) end)
	c:RegisterEffect(e)
end

-- Funciones de las cartas nuevas
function R.truetg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return true end end
function R.cttg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(ctfilter,tp,LOCATION_MZONE,0,1,nil) end
end
function R.ctop(n) return function(e,tp)
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
	local tc=Duel.SelectMatchingCard(tp,ctfilter,tp,LOCATION_MZONE,0,1,1,nil):GetFirst()
	if not tc then return end
	for i=1,n do if tc:IsCanAddCounter(CT,1) then tc:AddCounter(CT,1) end end
end end
function R.shieldop(e,tp)
	local e1=Effect.CreateEffect(e:GetHandler())
	e1:SetType(EFFECT_TYPE_FIELD)
	e1:SetCode(EFFECT_INDESTRUCTABLE_BATTLE)
	e1:SetTargetRange(LOCATION_MZONE,0)
	e1:SetTarget(aux.TargetBoolFunction(Card.IsSetCard,SET))
	e1:SetValue(1)
	e1:SetReset(RESET_PHASE|PHASE_END)
	Duel.RegisterEffect(e1,tp)
end
function R.gravetg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(sendf,tp,LOCATION_DECK,0,1,nil) end
	Duel.SetOperationInfo(0,CATEGORY_TOGRAVE,nil,1,tp,LOCATION_DECK)
end
function R.graveop(e,tp)
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TOGRAVE)
	local g=Duel.SelectMatchingCard(tp,sendf,tp,LOCATION_DECK,0,1,1,nil)
	if #g>0 then Duel.SendtoGrave(g,REASON_EFFECT) end
end
function R.dmgtg(n) return function(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return true end
	Duel.SetOperationInfo(0,CATEGORY_DAMAGE,nil,0,1-tp,n)
end end
function R.dmgop(n) return function(e,tp) Duel.Damage(1-tp,n,REASON_EFFECT) end end
function R.heal(n) return function(e,tp) Duel.Recover(tp,n,REASON_EFFECT) end end
local function rec(c,h) return c~=h and c:IsSetCard(SET) and c:IsAbleToDeck() end
function R.recycletg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(rec,tp,LOCATION_GRAVE,0,1,nil,e:GetHandler()) end
	Duel.SetOperationInfo(0,CATEGORY_TODECK,nil,1,tp,LOCATION_GRAVE)
end
function R.recycleop(e,tp)
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TODECK)
	local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(rec),tp,LOCATION_GRAVE,0,1,3,nil,e:GetHandler())
	if #g>0 then Duel.SendtoDeck(g,nil,SEQ_DECKSHUFFLE,REASON_EFFECT) end
end
function R.lifetg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(warpf,tp,LOCATION_GRAVE,0,1,nil) end
	Duel.SetOperationInfo(0,CATEGORY_TODECK,nil,1,tp,LOCATION_GRAVE)
end
function R.lifeop(e,tp)
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TODECK)
	local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(warpf),tp,LOCATION_GRAVE,0,1,5,nil)
	if #g>0 then
		local n=Duel.SendtoDeck(g,nil,SEQ_DECKSHUFFLE,REASON_EFFECT)
		if n>0 then Duel.Recover(tp,n*300,REASON_EFFECT) end
	end
end
function R.gemcon(e,tp) return Duel.IsExistingMatchingCard(Card.IsSetCard,tp,LOCATION_GRAVE,0,4,nil,SET) end
function R.gemtg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsPlayerCanDraw(tp,2) end
	Duel.SetOperationInfo(0,CATEGORY_DRAW,nil,0,tp,2)
end
function R.gemop(e,tp)
	if Duel.Draw(tp,2,REASON_EFFECT)==0 then return end
	Duel.ShuffleHand(tp)
	Duel.BreakEffect()
	Duel.DiscardHand(tp,nil,1,1,REASON_EFFECT+REASON_DISCARD)
end
function R.reborntg(e,tp,eg,ep,ev,re,r,rp,chk)
	local function f(c) return c:IsSetCard(SET) and c:IsCanBeSpecialSummoned(e,0,tp,false,false) end
	if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and Duel.IsExistingMatchingCard(f,tp,LOCATION_GRAVE,0,1,nil) end
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_GRAVE)
end
function R.rebornop(pos) return function(e,tp)
	if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end
	local function f(c) return c:IsSetCard(SET) and c:IsCanBeSpecialSummoned(e,0,tp,false,false,pos) end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
	local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(f),tp,LOCATION_GRAVE,0,1,1,nil)
	if #g>0 then Duel.SpecialSummon(g,0,tp,tp,false,false,pos) end
end end
function R.superray(c,id)
	R.fusspell(c,id,false)
end
function R.bazooka(c,id)
	local e=R.act(c,id,CATEGORY_ATKCHANGE,function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and chkc:IsFaceup() end
		if chk==0 then return Duel.IsExistingTarget(Card.IsFaceup,tp,0,LOCATION_MZONE,1,nil) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
		Duel.SelectTarget(tp,Card.IsFaceup,tp,0,LOCATION_MZONE,1,1,nil)
	end,function(e,tp)
		local tc=Duel.GetFirstTarget()
		if tc:IsRelateToEffect(e) and tc:IsFaceup() then
			tc:UpdateAttack(-1000,RESET_EVENT|RESETS_STANDARD|RESET_PHASE|PHASE_END,e:GetHandler())
			tc:UpdateDefense(-1000,RESET_EVENT|RESETS_STANDARD|RESET_PHASE|PHASE_END,e:GetHandler())
		end
	end)
	e:SetDescription(aux.Stringid(id,0))
	e:SetProperty(EFFECT_FLAG_CARD_TARGET+EFFECT_FLAG_DAMAGE_STEP)
	e:SetCondition(aux.StatChangeDamageStepCondition)
	e:SetHintTiming(TIMING_DAMAGE_STEP,TIMING_DAMAGE_STEP+TIMINGS_CHECK_MONSTER)
end
local function atkpos(c) return c:IsAttackPos() and c:IsCanChangePosition() end
function R.gravtg(e,tp,eg,ep,ev,re,r,rp,chk)
	local g=Duel.GetMatchingGroup(atkpos,tp,0,LOCATION_MZONE,nil)
	if chk==0 then return #g>0 end
	Duel.SetOperationInfo(0,CATEGORY_POSITION,g,#g,0,0)
end
function R.gravop(e,tp) Duel.ChangePosition(Duel.GetMatchingGroup(atkpos,tp,0,LOCATION_MZONE,nil),POS_FACEUP_DEFENSE) end
function R.boxop(e,tp)
	local g=pick(Card.IsSpellTrap,tp,LOCATION_ONFIELD,HINTMSG_DESTROY)
	if #g>0 and Duel.Destroy(g,REASON_EFFECT)>0 then
		Duel.BreakEffect()
		Duel.DiscardDeck(tp,1,REASON_EFFECT)
	end
end

function R.searchmill(f) return function(e,tp)
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND)
	local g=Duel.SelectMatchingCard(tp,addfilter,tp,LOCATION_DECK,0,1,1,nil,f)
	if #g>0 and Duel.SendtoHand(g,nil,REASON_EFFECT)>0 then
		Duel.ConfirmCards(1-tp,g)
		Duel.ShuffleDeck(tp)
		Duel.BreakEffect()
		Duel.DiscardDeck(tp,1,REASON_EFFECT)
	end
end end

-- v3
function R.isfspell(c) return c:IsCode(738415013,738415048) end
function R.normal(c,id,str,cat,tg,op) trigger(c,id,str,0,EVENT_SUMMON_SUCCESS,cat,tg,op) end
function R.millcounter(e,tp)
	Duel.DiscardDeck(tp,2,REASON_EFFECT)
	local h=e:GetHandler()
	if h:IsRelateToEffect(e) and h:IsFaceup() and h:IsCanAddCounter(CT,1) then h:AddCounter(CT,1) end
end
function R.millburn(e,tp)
	if Duel.DiscardDeck(tp,1,REASON_EFFECT)>0 then Duel.Damage(1-tp,600,REASON_EFFECT) end
end
function R.quick(c,id,str,cat,tg,op,cost)
	local e=R.ign(c,id,str,cat,tg,op)
	e:SetType(EFFECT_TYPE_QUICK_O)
	e:SetCode(EVENT_FREE_CHAIN)
	e:SetHintTiming(0,TIMING_END_PHASE+TIMINGS_CHECK_MONSTER)
	if cost then
		e:SetCost(function(e,tp,eg,ep,ev,re,r,rp,chk)
			if chk==0 then return e:GetHandler():IsCanRemoveCounter(tp,CT,1,REASON_COST) end
			e:GetHandler():RemoveCounter(tp,CT,1,REASON_COST)
		end)
	end
end
function R.standby(c,id,str)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,str))
	e:SetCategory(CATEGORY_COUNTER)
	e:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_F)
	e:SetCode(EVENT_PHASE+PHASE_STANDBY)
	e:SetRange(LOCATION_MZONE)
	e:SetCountLimit(1)
	e:SetCondition(function(e,tp) return Duel.IsTurnPlayer(tp) end)
	e:SetOperation(function(e)
		local h=e:GetHandler()
		if h:IsRelateToEffect(e) and h:IsFaceup() and h:IsCanAddCounter(CT,1) then h:AddCounter(CT,1) end
	end)
	c:RegisterEffect(e)
end
function R.percounter(c,n) single(c,EFFECT_UPDATE_ATTACK,function(e) return e:GetHandler():GetCounter(CT)*n end) end
function R.battlecounter(c,id,str)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,str))
	e:SetCategory(CATEGORY_COUNTER)
	e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_F)
	e:SetCode(EVENT_BATTLE_DESTROYING)
	e:SetCondition(aux.bdcon)
	e:SetOperation(function(e)
		local h=e:GetHandler()
		if h:IsFaceup() and h:IsCanAddCounter(CT,1) then h:AddCounter(CT,1) end
	end)
	c:RegisterEffect(e)
end
local function disf(c) return c:IsNegatableMonster() end
function R.distg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(disf,tp,0,LOCATION_MZONE,1,nil)
		and Duel.IsExistingMatchingCard(sendf,tp,LOCATION_DECK,0,1,nil) end
	Duel.SetOperationInfo(0,CATEGORY_TOGRAVE,nil,1,tp,LOCATION_DECK)
end
function R.disop(e,tp)
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TOGRAVE)
	local g=Duel.SelectMatchingCard(tp,sendf,tp,LOCATION_DECK,0,1,1,nil)
	if #g==0 or Duel.SendtoGrave(g,REASON_EFFECT)==0 then return end
	local tc=pick(disf,tp,LOCATION_MZONE,HINTMSG_NEGATE):GetFirst()
	if tc then tc:NegateEffects(e:GetHandler(),RESET_PHASE|PHASE_END,true) end
end
function R.rmtg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(Card.IsAbleToRemove,tp,0,LOCATION_ONFIELD,1,nil) end
	Duel.SetOperationInfo(0,CATEGORY_REMOVE,nil,1,1-tp,LOCATION_ONFIELD)
end
function R.rmop(e,tp)
	local g=pick(Card.IsAbleToRemove,tp,LOCATION_ONFIELD,HINTMSG_REMOVE)
	if #g>0 then Duel.Remove(g,POS_FACEUP,REASON_EFFECT) end
end
local function stcon(e,tp,eg,ep,ev,re,r,rp)
	return rp==1-tp and re:IsHasType(EFFECT_TYPE_ACTIVATE) and Duel.IsChainNegatable(ev)
end
local function stop(e,tp,eg,ep,ev,re,r,rp)
	if Duel.NegateActivation(ev) and re:GetHandler():IsRelateToEffect(re) then Duel.Destroy(eg,REASON_EFFECT) end
end
function R.stnegate(c,id,str)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,str))
	e:SetCategory(CATEGORY_NEGATE+CATEGORY_DESTROY)
	e:SetType(EFFECT_TYPE_QUICK_O)
	e:SetCode(EVENT_CHAINING)
	e:SetProperty(EFFECT_FLAG_DAMAGE_STEP+EFFECT_FLAG_DAMAGE_CAL)
	e:SetRange(LOCATION_MZONE)
	e:SetCountLimit(1)
	e:SetCondition(function(e,...) return not e:GetHandler():IsStatus(STATUS_BATTLE_DESTROYED) and stcon(e,...) end)
	e:SetCost(function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return e:GetHandler():IsCanRemoveCounter(tp,CT,1,REASON_COST) end
		e:GetHandler():RemoveCounter(tp,CT,1,REASON_COST)
	end)
	e:SetTarget(R.truetg)
	e:SetOperation(stop)
	c:RegisterEffect(e)
end
function R.clock(c,id)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetCategory(CATEGORY_NEGATE+CATEGORY_DESTROY)
	e:SetType(EFFECT_TYPE_ACTIVATE)
	e:SetCode(EVENT_CHAINING)
	e:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH)
	e:SetCondition(function(e,tp,...) return Duel.IsExistingMatchingCard(faceupr,tp,LOCATION_MZONE,0,1,nil) and stcon(e,tp,...) end)
	e:SetTarget(R.truetg)
	e:SetOperation(stop)
	c:RegisterEffect(e)
end
function R.lunar(c,id)
	R.fusspell(c,id,false,true)
end
function R.shieldall(e,tp)
	R.shieldop(e,tp)
	local e1=Effect.CreateEffect(e:GetHandler())
	e1:SetType(EFFECT_TYPE_FIELD)
	e1:SetCode(EFFECT_INDESTRUCTABLE_EFFECT)
	e1:SetTargetRange(LOCATION_MZONE,0)
	e1:SetTarget(aux.TargetBoolFunction(Card.IsSetCard,SET))
	e1:SetValue(1)
	e1:SetReset(RESET_PHASE|PHASE_END)
	Duel.RegisterEffect(e1,tp)
end

-- v4
local function crashf(c) return (c:IsSetCard(MASK) or c:IsCode(738415013,738415048)) end
function R.crash(c,id)
	R.onsummon(c,id,0,CATEGORY_TOHAND+CATEGORY_DECKDES,R.addtg(crashf,LOCATION_DECK),function(e,tp)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND)
		local g=Duel.SelectMatchingCard(tp,addfilter,tp,LOCATION_DECK,0,1,1,nil,crashf)
		if #g>0 and Duel.SendtoHand(g,nil,REASON_EFFECT)>0 then
			Duel.ConfirmCards(1-tp,g)
			Duel.ShuffleDeck(tp)
			Duel.BreakEffect()
			Duel.DiscardDeck(tp,2,REASON_EFFECT)
		end
	end)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,1))
	e:SetCategory(CATEGORY_SPECIAL_SUMMON)
	e:SetType(EFFECT_TYPE_IGNITION)
	e:SetRange(LOCATION_MZONE)
	e:SetCountLimit(1,{id,1})
	e:SetTarget(R.fustg(false,true))
	e:SetOperation(R.fusop(false,true))
	c:RegisterEffect(e)
	R.sent(c,id,2,2,CATEGORY_SPECIAL_SUMMON,R.selftg,R.selfop)
end
function R.coco(c,id)
	R.handss(c,id,0,3,R.cococon)
	R.onsummon(c,id,1,CATEGORY_TOHAND+CATEGORY_DECKDES,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsPlayerCanDiscardDeck(tp,3) end
		Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_DECK)
	end,function(e,tp)
		if not Duel.IsPlayerCanDiscardDeck(tp,3) then return end
		Duel.ConfirmDecktop(tp,3)
		local g=Duel.GetDecktopGroup(tp,3)
		Duel.DisableShuffleCheck()
		local th=g:Filter(function(x) return x:IsSetCard(SET) and x:IsAbleToHand() end,nil)
		if #th>0 then
			Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND)
			local sg=th:Select(tp,1,1,nil)
			if Duel.SendtoHand(sg,nil,REASON_EFFECT)>0 then
				Duel.ConfirmCards(1-tp,sg)
				Duel.ShuffleHand(tp)
			end
			g:Sub(sg)
		end
		Duel.DisableShuffleCheck()
		Duel.SendtoGrave(g,REASON_EFFECT+REASON_EXCAVATE)
	end)
	R.sent(c,id,2,2,CATEGORY_DRAW,R.draw1tg,R.draw1op)
end

-- Fusión propia: no depende de proc_fusion_spell.lua
local FREASON=REASON_EFFECT+REASON_MATERIAL+REASON_FUSION
local function fusmats(e,tp,usegy)
	local mg=Duel.GetFusionMaterial(tp):Filter(function(c) return not c:IsImmuneToEffect(e) and c:IsAbleToGrave() end,nil)
	if usegy then
		mg:Merge(Duel.GetMatchingGroup(function(c) return c:IsSetCard(SET) and c:IsType(TYPE_MONSTER)
			and c:IsCanBeFusionMaterial() and c:IsAbleToDeck() end,tp,LOCATION_GRAVE,0,nil))
	end
	return mg
end
local function fustarget(c,e,tp,mg,gc)
	return c:IsType(TYPE_FUSION) and c:IsSetCard(SET) and c:IsCanBeSpecialSummoned(e,SUMMON_TYPE_FUSION,tp,false,false)
		and c:CheckFusionMaterial(mg,gc,tp)
end
local function fustg(usegy,useself)
	return function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then
			local gc=useself and e:GetHandler() or nil
			return Duel.IsExistingMatchingCard(fustarget,tp,LOCATION_EXTRA,0,1,nil,e,tp,fusmats(e,tp,usegy),gc)
		end
		Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_EXTRA)
	end
end
local function fusop(usegy,useself)
	return function(e,tp)
		local gc=nil
		if useself then
			gc=e:GetHandler()
			if not gc:IsRelateToEffect(e) or gc:IsFacedown() or not gc:IsControler(tp) then return end
		end
		local mg=fusmats(e,tp,usegy)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
		local tc=Duel.SelectMatchingCard(tp,fustarget,tp,LOCATION_EXTRA,0,1,1,nil,e,tp,mg,gc):GetFirst()
		if not tc then return end
		local mat=Duel.SelectFusionMaterial(tp,tc,mg,gc,tp)
		if not mat or #mat==0 then return end
		tc:SetMaterial(mat)
		local gy=mat:Filter(Card.IsLocation,nil,LOCATION_GRAVE)
		mat:Sub(gy)
		if #mat>0 then Duel.SendtoGrave(mat,FREASON) end
		if #gy>0 then Duel.SendtoDeck(gy,nil,2,FREASON) end
		Duel.BreakEffect()
		if Duel.SpecialSummon(tc,SUMMON_TYPE_FUSION,tp,tp,false,false,POS_FACEUP)>0 then tc:CompleteProcedure() end
	end
end
local function fusspell(c,id,usegy,oath)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetCategory(CATEGORY_SPECIAL_SUMMON)
	e:SetType(EFFECT_TYPE_ACTIVATE)
	e:SetCode(EVENT_FREE_CHAIN)
	if oath then e:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH) else e:SetCountLimit(1,id) end
	e:SetHintTiming(0,TIMING_END_PHASE)
	e:SetTarget(fustg(usegy,false))
	e:SetOperation(fusop(usegy,false))
	c:RegisterEffect(e)
end
R.fusspell,R.fustg,R.fusop=fusspell,fustg,fusop
