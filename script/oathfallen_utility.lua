-- Funciones comunes de Seraph Choir
OC={}
OC.SET=0xf6a
OC.ARCH=0x2f6a
OC.q={}
function OC.flush()
	for _,v in ipairs(OC.q) do v[1]:RegisterEffect(v[2]) end
	OC.q={}
end
function OC.mon(c) return c:IsSetCard(OC.SET) and c:IsMonster() end
function OC.fmon(c) return c:IsFaceup() and OC.mon(c) end
function OC.st(c) return c:IsSetCard(OC.SET) and c:IsSpellTrap() end
function OC.trap(c) return c:IsSetCard(OC.SET) and c:IsTrap() end
function OC.spell(c) return c:IsSetCard(OC.SET) and c:IsSpell() end
function OC.has(tp,f,loc,ex,...) return Duel.IsExistingMatchingCard(f,tp,loc,0,1,ex,...) end
function OC.pick(tp,hint,f,loc,oloc,ex,...)
	Duel.Hint(HINT_SELECTMSG,tp,hint)
	return Duel.SelectMatchingCard(tp,f,tp,loc,oloc,1,1,ex,...)
end
function OC.search(tp,f,loc,ex)
	local g=OC.pick(tp,HINTMSG_ATOHAND,aux.AND(f,Card.IsAbleToHand),loc,0,ex)
	if #g>0 then
		Duel.SendtoHand(g,nil,REASON_EFFECT)
		Duel.ConfirmCards(1-tp,g)
	end
end
function OC.thtg(f,loc)
	return function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return OC.has(tp,aux.AND(f,Card.IsAbleToHand),loc,nil) end
		Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,loc)
	end
end
function OC.thop(f,loc)
	return function(e,tp) OC.search(tp,f,loc) end
end
function OC.trig(c,id,code,cond,tg,op,forced)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetType(EFFECT_TYPE_SINGLE+(forced and EFFECT_TYPE_TRIGGER_F or EFFECT_TYPE_TRIGGER_O))
	if not forced then e:SetProperty(EFFECT_FLAG_DELAY) end
	e:SetCode(code)
	if cond then e:SetCondition(cond) end
	if tg then e:SetTarget(tg) end
	e:SetOperation(op)
	OC.q[#OC.q+1]={c,e}
	return e
end
function OC.act(c,code,cond,tg,op)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_ACTIVATE)
	e:SetCode(code or EVENT_FREE_CHAIN)
	if cond then e:SetCondition(cond) end
	if tg then e:SetTarget(tg) end
	if op then e:SetOperation(op) end
	OC.q[#OC.q+1]={c,e}
	return e
end
function OC.field(c,range,code,s,o,tg,val,cond)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_FIELD)
	e:SetRange(range)
	e:SetCode(code)
	e:SetTargetRange(s,o)
	if tg then e:SetTarget(tg) end
	if val then e:SetValue(val) end
	if cond then e:SetCondition(cond) end
	OC.q[#OC.q+1]={c,e}
	return e
end
function OC.give(src,tc,code,val,reset,count)
	local e=Effect.CreateEffect(src)
	e:SetType(EFFECT_TYPE_SINGLE)
	e:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
	e:SetCode(code)
	if val then e:SetValue(val) end
	e:SetReset(RESET_EVENT+RESETS_STANDARD+(reset or 0),count or 1)
	tc:RegisterEffect(e)
	return e
end
function OC.player(src,p,code,tg,val,reset,count,cond)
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
function OC.turns(p,n)
	if Duel.GetTurnPlayer()==p then return 2*n+1 end
	return 2*n
end
function OC.ban_name(src,p,code,reset,count)
	local f=function(e,c) return c:IsCode(code) end
	for _,v in ipairs({EFFECT_CANNOT_SUMMON,EFFECT_CANNOT_SPECIAL_SUMMON,EFFECT_CANNOT_FLIP_SUMMON,EFFECT_CANNOT_MSET}) do
		OC.player(src,p,v,f,nil,reset,count)
	end
end
function OC.negate(src,tc,reset,count)
	OC.give(src,tc,EFFECT_DISABLE,nil,reset,count)
	OC.give(src,tc,EFFECT_DISABLE_EFFECT,nil,reset,count)
end
-- Castigo Divino: solo al ser destruido en batalla
function OC.castigo(c,id,fn)
	OC.trig(c,id,EVENT_BATTLE_DESTROYED,nil,nil,function(e,tp)
		local rc=e:GetHandler():GetReasonCard()
		if rc then fn(e,tp,rc,rc:GetControler(),rc:IsRelateToBattle()) end
	end,true)
end
function OC.castigo_max(c,id,fn)
	OC.trig(c,id,EVENT_DESTROYED,function(e,tp,eg,ep,ev,re,r,rp)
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
function OC.proc(c,id,f)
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
function OC.no_response(c)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
	e:SetCode(EVENT_SPSUMMON_SUCCESS)
	e:SetCondition(function(e) return e:GetHandler():IsSummonType(SUMMON_TYPE_SYNCHRO) end)
	e:SetOperation(function() Duel.SetChainLimitTillChainEnd(function(re,rp,tp) return rp==tp end) end)
	c:RegisterEffect(e)
end
function OC.synchro(c)
	c:EnableReviveLimit()
end
function OC.require(c,f)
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
function OC.arch(c) return c:IsSetCard(OC.ARCH) and c:IsMonster() and (c:IsFaceup() or c:IsLocation(LOCATION_GRAVE)) end

OC.CT=0xea
OC.CON=0x1f6a
OC.MEPH=99600054
function OC.con(c) return c:IsFaceup() and c:IsSetCard(OC.CON) end
function OC.cons(tp) return Duel.GetMatchingGroup(OC.con,tp,LOCATION_SZONE,0,nil) end
function OC.count(tp)
	local n=0
	for c in OC.cons(tp):Iter() do n=n+c:GetCounter(OC.CT) end
	return n
end
function OC.room(c) return OC.con(c) and c:IsCanAddCounter(OC.CT,1) end
function OC.canadd(tp) return Duel.IsExistingMatchingCard(OC.room,tp,LOCATION_SZONE,0,1,nil) end
function OC.add(tp,n)
	for i=1,n do
		local g=Duel.GetMatchingGroup(OC.room,tp,LOCATION_SZONE,0,nil)
		if #g==0 then return end
		if #g>1 then
			Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_COUNTER)
			g=g:Select(tp,1,1,nil)
		end
		g:GetFirst():AddCounter(OC.CT,1)
	end
end
function OC.price(tp,n)
	if Duel.GetFlagEffect(tp,OC.MEPH)==0 and Duel.IsExistingMatchingCard(aux.FaceupFilter(Card.IsCode,OC.MEPH),tp,LOCATION_MZONE,0,1,nil) then return n-1,true end
	return n,false
end
function OC.can(tp,n)
	local m=OC.price(tp,n)
	return m<=0 or Duel.IsCanRemoveCounter(tp,1,0,OC.CT,m,REASON_COST)
end
function OC.pay(tp,n)
	local m,disc=OC.price(tp,n)
	if disc then Duel.RegisterFlagEffect(tp,OC.MEPH,RESET_PHASE+PHASE_END,0,1) end
	if m>0 then Duel.RemoveCounter(tp,1,0,OC.CT,m,REASON_COST) end
end
function OC.cobro(n)
	return function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return OC.can(tp,n) end
		OC.pay(tp,n)
	end
end
function OC.synset(c) return OC.fmon(c) and c:IsType(TYPE_SYNCHRO) end
-- efecto de ignicion (o rapido) en el campo
function OC.ign(c,id,cost,tg,op,prop)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetType(EFFECT_TYPE_IGNITION)
	e:SetRange(LOCATION_MZONE)
	e:SetCountLimit(1)
	if prop then e:SetProperty(prop) end
	if cost then e:SetCost(cost) end
	if tg then e:SetTarget(tg) end
	e:SetOperation(op)
	OC.q[#OC.q+1]={c,e}
	return e
end
-- seleccionar 1 objetivo y aplicar
function OC.pick1(f,sloc,oloc,fn,hint)
	local tg=function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsLocation(sloc|oloc) and f(chkc,e,tp) and chkc:IsControler(sloc>0 and tp or 1-tp) end
		if chk==0 then return Duel.IsExistingTarget(f,tp,sloc,oloc,1,nil,e,tp) end
		Duel.Hint(HINT_SELECTMSG,tp,hint or HINTMSG_TARGET)
		Duel.SelectTarget(tp,f,tp,sloc,oloc,1,1,nil,e,tp)
	end
	local op=function(e,tp)
		local tc=Duel.GetFirstTarget()
		if tc and tc:IsRelateToEffect(e) then fn(e,tp,tc) end
	end
	return tg,op
end
function OC.sync(e) return e:GetHandler():IsSummonType(SUMMON_TYPE_SYNCHRO) end
