-- Funciones compartidas del arquetipo Synaptron
if SynLib then return end
SynLib={}
local R=SynLib
R.SET=0x7c3
R.CT=0x7c3
local SET,CT=R.SET,R.CT
R.CENTRO=738417001
function R.isS(c) return c:IsSetCard(SET) end
function R.mon(c) return c:IsSetCard(SET) and c:IsType(TYPE_MONSTER) end
function R.fs(c) return c:IsFaceup() and c:IsSetCard(SET) end
function R.fmon(c) return c:IsFaceup() and R.mon(c) end
function R.tuner(c) return R.fmon(c) and c:IsType(TYPE_TUNER) end
function R.syn(c) return R.fmon(c) and c:IsType(TYPE_SYNCHRO) end
function R.has(tp,f) return Duel.IsExistingMatchingCard(f,tp,LOCATION_MZONE,0,1,nil) end
function R.lvmax(n) return function(c) return R.mon(c) and c:IsLevelBelow(n) end end
function R.centro(c) return c:IsFaceup() and c:IsCode(R.CENTRO) end
function R.isC(c) return c:IsCode(R.CENTRO) end

function R.eff(c,id,str,typ,code,range,cat,con,cost,tg,op,prop)
	local e=Effect.CreateEffect(c)
	if str then e:SetDescription(aux.Stringid(id,str)) end
	e:SetType(typ)
	if code then e:SetCode(code) end
	if range then e:SetRange(range) end
	if cat then e:SetCategory(cat) end
	if prop then e:SetProperty(prop) end
	if con then e:SetCondition(con) end
	if cost then e:SetCost(cost) end
	if tg then e:SetTarget(tg) end
	if op then e:SetOperation(op) end
	return e
end
function R.reg(c,e,n) if n then e:SetCountLimit(1,{c:GetOriginalCode(),n}) end c:RegisterEffect(e) return e end

-- Invocación por Sincronía
function R.synchro(c,needsyn,min)
	local f=aux.FilterBoolFunctionEx(Card.IsSetCard,SET)
	local nt=Synchro.NonTunerEx(Card.IsSetCard,SET)
	if needsyn then
		Synchro.AddProcedure(c,f,1,1,nt,min or 1,99,nil,nil,nil,function(g,sc,tp) return g:IsExists(function(tc) return tc:IsType(TYPE_SYNCHRO) and not tc:IsType(TYPE_TUNER) end,1,nil) end)
	else
		Synchro.AddProcedure(c,f,1,1,nt,1,99)
	end
	c:EnableReviveLimit()
end
function R.onsyn(c,id,str,n,cat,tg,op)
	local e=R.eff(c,id,str,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_SPSUMMON_SUCCESS,nil,cat,function(e) return e:GetHandler():IsSummonType(SUMMON_TYPE_SYNCHRO) end,nil,tg,op,EFFECT_FLAG_DELAY)
	return R.reg(c,e,n)
end
-- Al ser Invocada de Modo Normal (kind: "n" normal, "s" especial, "ns" ambas)
function R.onsum(c,id,str,n,cat,tg,op,kind)
	local e=R.eff(c,id,str,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_SUMMON_SUCCESS,nil,cat,nil,nil,tg,op,EFFECT_FLAG_DELAY)
	e:SetCountLimit(1,{id,n})
	if kind~="s" then c:RegisterEffect(e) end
	if kind=="s" or kind=="ns" then
		local e2=e:Clone()
		e2:SetCode(EVENT_SPSUMMON_SUCCESS)
		c:RegisterEffect(e2)
	end
end
-- Si es enviada al Cementerio como Material de Sincronía
function R.asmat(c,id,str,n,cat,tg,op)
	local e=R.eff(c,id,str,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_BE_MATERIAL,nil,cat,function(e,tp,eg,ep,ev,re,r) return e:GetHandler():IsLocation(LOCATION_GRAVE) and r==REASON_SYNCHRO end,nil,tg,op,EFFECT_FLAG_DELAY)
	e:SetCountLimit(1,{id,n})
	c:RegisterEffect(e)
end
-- La Sincronía que la use como material gana algo
function R.grant(c,fn,id,n)
	local e=R.eff(c,c:GetOriginalCode(),nil,EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS,EVENT_BE_MATERIAL,nil,nil,function(e,tp,eg,ep,ev,re,r) return r==REASON_SYNCHRO end,nil,nil,function(e)
		local h=e:GetHandler()
		local rc=h:GetReasonCard()
		if rc and rc:IsSetCard(SET) then fn(h,rc) end
	end)
	if n then e:SetCountLimit(1,{id,n}) end
	c:RegisterEffect(e)
end
function R.handproc(c,id,cond,oath)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,15))
	e:SetType(EFFECT_TYPE_FIELD)
	e:SetCode(EFFECT_SPSUMMON_PROC)
	e:SetProperty(EFFECT_FLAG_UNCOPYABLE)
	e:SetRange(LOCATION_HAND)
	e:SetCountLimit(1,oath and id or {id,0},EFFECT_COUNT_CODE_OATH)
	e:SetCondition(function(e,c)
		if c==nil then return true end
		local tp=c:GetControler()
		return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and cond(tp)
	end)
	c:RegisterEffect(e)
end

local function thf(c,f) return f(c) and c:IsAbleToHand() end
function R.thtg(f,loc) return function(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(thf,tp,loc,0,1,e:GetHandler(),f) end
	Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,loc)
end end
function R.thdo(tp,f,loc,max,ex)
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND)
	local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(thf),tp,loc,0,1,max or 1,ex,f)
	if #g>0 then
		Duel.SendtoHand(g,nil,REASON_EFFECT)
		Duel.ConfirmCards(1-tp,g)
	end
end
function R.thop(f,loc) return function(e,tp) R.thdo(tp,f,loc) end end

local function spf(c,e,tp,f,pos) return f(c) and c:IsCanBeSpecialSummoned(e,0,tp,false,false,pos) end
function R.sptg(f,loc,pos) pos=pos or POS_FACEUP return function(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and Duel.IsExistingMatchingCard(spf,tp,loc,0,1,nil,e,tp,f,pos) end
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,loc)
end end
function R.spdo(e,tp,f,loc,pos,negate)
	pos=pos or POS_FACEUP
	if Duel.GetLocationCount(tp,LOCATION_MZONE)<1 then return end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
	local tc=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(spf),tp,loc,0,1,1,nil,e,tp,f,pos):GetFirst()
	if not tc then return end
	if Duel.SpecialSummonStep(tc,0,tp,tp,false,false,pos) and negate then
		R.temp(e:GetHandler(),tc,EFFECT_DISABLE,nil,RESET_EVENT+RESETS_STANDARD)
		R.temp(e:GetHandler(),tc,EFFECT_DISABLE_EFFECT,nil,RESET_EVENT+RESETS_STANDARD)
	end
	Duel.SpecialSummonComplete()
end
function R.spop(f,loc,pos,negate) return function(e,tp) R.spdo(e,tp,f,loc,pos,negate) end end

function R.temp(src,c,code,val,reset,prop)
	local e=Effect.CreateEffect(src)
	e:SetType(EFFECT_TYPE_SINGLE)
	e:SetCode(code)
	if val then e:SetValue(val) end
	if prop then e:SetProperty(prop) end
	e:SetReset(reset or (RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END))
	c:RegisterEffect(e)
	return e
end

-- Contadores de Aprendizaje
function R.cancharge(c,n) return c:IsFaceup() and c:IsCanAddCounter(CT,n or 1) end
function R.charge(tp,n,f)
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_COUNTER)
	local tc=Duel.SelectMatchingCard(tp,function(c) return (not f or f(c)) and c:IsSetCard(SET) and c:IsFaceup() and c:IsCanAddCounter(CT,1) end,tp,LOCATION_ONFIELD,0,1,1,nil):GetFirst()
	if not tc then return end
	for i=1,n do if tc:IsCanAddCounter(CT,1) then tc:AddCounter(CT,1) end end
end
function R.canpay(tp,n) return Duel.IsCanRemoveCounter(tp,1,0,CT,n,REASON_COST) end
function R.pay(n) return function(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return R.canpay(tp,n) end
	Duel.RemoveCounter(tp,1,0,CT,n,REASON_COST)
end end

-- Destierro temporal (vuelve en la End Phase, "turns" turnos después)
function R.banish(src,tc,turns)
	local tp=src:GetControler()
	if Duel.Remove(tc,tc:GetPosition(),REASON_EFFECT+REASON_TEMPORARY)==0 or not tc:IsLocation(LOCATION_REMOVED) then return end
	local fid=src:GetFieldID()
	tc:RegisterFlagEffect(R.CENTRO,RESET_EVENT+RESETS_STANDARD,0,1,fid)
	local e=Effect.CreateEffect(src)
	e:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e:SetCode(EVENT_PHASE+PHASE_END)
	e:SetCountLimit(1)
	e:SetLabel(Duel.GetTurnCount()+turns)
	e:SetLabelObject(tc)
	e:SetCondition(function(e) return Duel.GetTurnCount()>=e:GetLabel() end)
	e:SetOperation(function(e)
		local c=e:GetLabelObject()
		if c:GetFlagEffect(R.CENTRO)>0 then Duel.ReturnToField(c) end
		e:Reset()
	end)
	Duel.RegisterEffect(e,tp)
end
