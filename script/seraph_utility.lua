-- Funciones comunes de Seraph Choir
SC={}
SC.SET=0xf5c
SC.ARCH=0x1f5c
SC.q={}
function SC.flush()
	for _,v in ipairs(SC.q) do v[1]:RegisterEffect(v[2]) end
	SC.q={}
end
function SC.mon(c) return c:IsSetCard(SC.SET) and c:IsMonster() end
function SC.fmon(c) return c:IsFaceup() and SC.mon(c) end
function SC.st(c) return c:IsSetCard(SC.SET) and c:IsSpellTrap() end
function SC.trap(c) return c:IsSetCard(SC.SET) and c:IsTrap() end
function SC.spell(c) return c:IsSetCard(SC.SET) and c:IsSpell() end
function SC.has(tp,f,loc,ex,...) return Duel.IsExistingMatchingCard(f,tp,loc,0,1,ex,...) end
function SC.pick(tp,hint,f,loc,oloc,ex,...)
	Duel.Hint(HINT_SELECTMSG,tp,hint)
	return Duel.SelectMatchingCard(tp,f,tp,loc,oloc,1,1,ex,...)
end
function SC.search(tp,f,loc,ex)
	local g=SC.pick(tp,HINTMSG_ATOHAND,aux.AND(f,Card.IsAbleToHand),loc,0,ex)
	if #g>0 then
		Duel.SendtoHand(g,nil,REASON_EFFECT)
		Duel.ConfirmCards(1-tp,g)
	end
end
function SC.thtg(f,loc)
	return function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return SC.has(tp,aux.AND(f,Card.IsAbleToHand),loc,nil) end
		Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,loc)
	end
end
function SC.thop(f,loc)
	return function(e,tp) SC.search(tp,f,loc) end
end
function SC.trig(c,id,code,cond,tg,op,forced)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetType(EFFECT_TYPE_SINGLE+(forced and EFFECT_TYPE_TRIGGER_F or EFFECT_TYPE_TRIGGER_O))
	if not forced then e:SetProperty(EFFECT_FLAG_DELAY) end
	e:SetCode(code)
	if cond then e:SetCondition(cond) end
	if tg then e:SetTarget(tg) end
	e:SetOperation(op)
	SC.q[#SC.q+1]={c,e}
	return e
end
function SC.act(c,code,cond,tg,op)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_ACTIVATE)
	e:SetCode(code or EVENT_FREE_CHAIN)
	if cond then e:SetCondition(cond) end
	if tg then e:SetTarget(tg) end
	if op then e:SetOperation(op) end
	SC.q[#SC.q+1]={c,e}
	return e
end
function SC.field(c,range,code,s,o,tg,val,cond)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_FIELD)
	e:SetRange(range)
	e:SetCode(code)
	e:SetTargetRange(s,o)
	if tg then e:SetTarget(tg) end
	if val then e:SetValue(val) end
	if cond then e:SetCondition(cond) end
	SC.q[#SC.q+1]={c,e}
	return e
end
function SC.give(src,tc,code,val,reset,count)
	local e=Effect.CreateEffect(src)
	e:SetType(EFFECT_TYPE_SINGLE)
	e:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
	e:SetCode(code)
	if val then e:SetValue(val) end
	e:SetReset(RESET_EVENT+RESETS_STANDARD+(reset or 0),count or 1)
	tc:RegisterEffect(e)
	return e
end
function SC.player(src,p,code,tg,val,reset,count,cond)
	local e=Effect.CreateEffect(src)
	e:SetType(EFFECT_TYPE_FIELD)
	e:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
	e:SetCode(code)
	e:SetTargetRange(1,0)
	if tg then e:SetTarget(tg) end
	if val then e:SetValue(val) end
	if cond then e:SetCondition(cond) end
	if reset then e:SetReset(reset,count or 1) end
	Duel.RegisterEffect(e,p)
end
-- numero de End Phases hasta cubrir n turnos propios de p
function SC.turns(p,n)
	if Duel.GetTurnPlayer()==p then return 2*n+1 end
	return 2*n
end
function SC.ban_name(src,p,code,reset,count)
	local f=function(e,c) return c:IsCode(code) end
	for _,v in ipairs({EFFECT_CANNOT_SUMMON,EFFECT_CANNOT_SPECIAL_SUMMON,EFFECT_CANNOT_FLIP_SUMMON,EFFECT_CANNOT_MSET}) do
		SC.player(src,p,v,f,nil,reset,count)
	end
end
function SC.negate(src,tc,reset,count)
	SC.give(src,tc,EFFECT_DISABLE,nil,reset,count)
	SC.give(src,tc,EFFECT_DISABLE_EFFECT,nil,reset,count)
end
-- Castigo Divino: solo al ser destruido en batalla
function SC.castigo(c,id,fn)
	SC.trig(c,id,EVENT_BATTLE_DESTROYED,nil,nil,function(e,tp)
		local rc=e:GetHandler():GetReasonCard()
		if rc then fn(e,tp,rc,rc:GetControler(),rc:IsRelateToBattle()) end
	end,true)
end
function SC.castigo_max(c,id,fn)
	SC.trig(c,id,EVENT_DESTROYED,function(e,tp,eg,ep,ev,re,r,rp)
		local c=e:GetHandler()
		return c:IsReason(REASON_BATTLE) or (c:IsReason(REASON_EFFECT) and rp==1-c:GetPreviousControler())
	end,nil,function(e,tp)
		local p=1-e:GetHandler():GetPreviousControler()
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TARGET)
		local g=Duel.SelectMatchingCard(tp,aux.TRUE,p,LOCATION_MZONE,0,1,1,nil)
		if #g>0 then Duel.HintSelection(g) end
		fn(e,tp,g:GetFirst(),p)
	end,true)
end
function SC.proc(c,id,f)
	local p=Effect.CreateEffect(c)
	p:SetType(EFFECT_TYPE_FIELD)
	p:SetProperty(EFFECT_FLAG_UNCOPYABLE)
	p:SetCode(EFFECT_SPSUMMON_PROC)
	p:SetRange(LOCATION_HAND)
	p:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH)
	p:SetCondition(function(e,c)
		if c==nil then return true end
		local tp=c:GetControler()
		return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and f(tp)
	end)
	c:RegisterEffect(p)
end
function SC.no_response(c)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
	e:SetCode(EVENT_SPSUMMON_SUCCESS)
	e:SetCondition(function(e) return e:GetHandler():IsSummonType(SUMMON_TYPE_SYNCHRO) end)
	e:SetOperation(function() Duel.SetChainLimitTillChainEnd(function(re,rp,tp) return rp==tp end) end)
	c:RegisterEffect(e)
end
function SC.synchro(c)
	c:EnableReviveLimit()
end
function SC.require(c,f)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_SINGLE)
	e:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e:SetCode(EFFECT_SPSUMMON_CONDITION)
	e:SetValue(function(e,se,sp,st)
		if (st&SUMMON_TYPE_SYNCHRO)~=SUMMON_TYPE_SYNCHRO then return true end
		return Duel.IsExistingMatchingCard(f,sp,LOCATION_MZONE+LOCATION_GRAVE,0,1,nil)
	end)
	c:RegisterEffect(e)
end
function SC.arch(c) return c:IsSetCard(SC.ARCH) and c:IsMonster() and (c:IsFaceup() or c:IsLocation(LOCATION_GRAVE)) end
