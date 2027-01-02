-- Funciones compartidas del arquetipo Testamentum
if TestaLib then return end
TestaLib={}
local R=TestaLib
local SET=0x7b2
local B=738416000
R.SET=SET
function R.id(n) return B+n end
R.MOISES={R.id(6),R.id(44),R.id(54)}
R.DAVID={R.id(5),R.id(42)}
R.JOSUE={R.id(15)}
R.RUM={R.id(32),R.id(33),R.id(34)}

local function inlist(c,l) for _,v in ipairs(l) do if c:IsCode(v) then return true end end return false end
R.inlist=inlist
function R.isT(c) return c:IsSetCard(SET) end
function R.mon(c) return c:IsSetCard(SET) and c:IsType(TYPE_MONSTER) end
function R.fmon(c) return c:IsFaceup() and R.mon(c) end
function R.xyz(c) return c:IsFaceup() and c:IsSetCard(SET) and c:IsType(TYPE_XYZ) end
function R.lv4(c) return R.mon(c) and c:IsLevel(4) end
function R.spell(c) return R.isT(c) and c:IsType(TYPE_SPELL) end
function R.trap(c) return R.isT(c) and c:IsType(TYPE_TRAP) end
function R.has(tp,f) return Duel.IsExistingMatchingCard(f,tp,LOCATION_MZONE,0,1,nil) end
function R.named(c,l) return c:IsFaceup() and (inlist(c,l) or c:GetOverlayGroup():IsExists(inlist,1,nil,l)) end
function R.hasnamed(tp,l) return Duel.IsExistingMatchingCard(R.named,tp,LOCATION_MZONE,0,1,nil,l) end
function R.matnamed(c,l) return c:GetOverlayGroup():IsExists(inlist,1,nil,l) end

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

-- "Cuando es Invocada de Modo Normal (o Especial)"
function R.onsum(c,id,str,n,cat,tg,op,both,con)
	local e=R.eff(c,id,str,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O,EVENT_SUMMON_SUCCESS,nil,cat,con,nil,tg,op,EFFECT_FLAG_DELAY)
	e:SetCountLimit(1,{id,n})
	c:RegisterEffect(e)
	if both then
		local e2=e:Clone()
		e2:SetCode(EVENT_SPSUMMON_SUCCESS)
		c:RegisterEffect(e2)
	end
end

-- Invocación Especial propia desde la mano
function R.handproc(c,id,n,cond)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,15))
	e:SetType(EFFECT_TYPE_FIELD)
	e:SetCode(EFFECT_SPSUMMON_PROC)
	e:SetProperty(EFFECT_FLAG_UNCOPYABLE)
	e:SetRange(LOCATION_HAND)
	e:SetCountLimit(1,{id,n},EFFECT_COUNT_CODE_OATH)
	e:SetCondition(function(e,c)
		if c==nil then return true end
		local tp=c:GetControler()
		return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and cond(tp)
	end)
	c:RegisterEffect(e)
end

-- Buscar / recuperar
local function thf(c,f) return f(c) and c:IsAbleToHand() end
function R.thtg(f,loc) return function(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(thf,tp,loc,0,1,e:GetHandler(),f) end
	Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,loc)
end end
function R.thdo(tp,f,loc)
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND)
	local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(thf),tp,loc,0,1,1,nil,f)
	if #g>0 then
		Duel.SendtoHand(g,nil,REASON_EFFECT)
		Duel.ConfirmCards(1-tp,g)
	end
end
function R.thop(f,loc) return function(e,tp) R.thdo(tp,f,loc) end end

-- Invocar de Modo Especial desde mano/Deck/Cementerio
local function spf(c,e,tp,f,pos) return f(c) and c:IsCanBeSpecialSummoned(e,0,tp,false,false,pos) end
function R.sptg(f,loc,pos) pos=pos or POS_FACEUP return function(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and Duel.IsExistingMatchingCard(spf,tp,loc,0,1,nil,e,tp,f,pos) end
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,loc)
end end
function R.spop(f,loc,pos) pos=pos or POS_FACEUP return function(e,tp)
	if Duel.GetLocationCount(tp,LOCATION_MZONE)<1 then return end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
	local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(spf),tp,loc,0,1,1,nil,e,tp,f,pos)
	if #g>0 then Duel.SpecialSummon(g,0,tp,tp,false,false,pos) end
end end

-- Coste: desacoplar
function R.detach(n) return function(e,tp,eg,ep,ev,re,r,rp,chk)
	local c=e:GetHandler()
	if chk==0 then return c:CheckRemoveOverlayCard(tp,n,REASON_COST) end
	c:RemoveOverlayCard(tp,n,n,REASON_COST)
end end

-- Efecto temporal sobre una carta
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

-- Efecto concedido como material XYZ
function R.mat(c,code,val,typ)
	local e=Effect.CreateEffect(c)
	e:SetType(typ or EFFECT_TYPE_XMATERIAL)
	if not typ then
		e:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
		e:SetRange(LOCATION_MZONE)
	end
	e:SetCode(code)
	if val then e:SetValue(val) end
	c:RegisterEffect(e)
	return e
end

-- Subida de Rango
local function rumex(c,e,tp,mc,rk)
	return c:IsType(TYPE_XYZ) and c:IsSetCard(SET) and c:IsRank(rk) and mc:IsCanBeXyzMaterial(c,tp)
		and Duel.GetLocationCountFromEx(tp,tp,mc,c)>0 and c:IsCanBeSpecialSummoned(e,SUMMON_TYPE_XYZ,tp,false,false)
end
function R.canrum(c,e,tp,rk) return Duel.IsExistingMatchingCard(rumex,tp,LOCATION_EXTRA,0,1,nil,e,tp,c,rk) end
function R.rankup(e,tp,tc,rk)
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
	local sc=Duel.SelectMatchingCard(tp,rumex,tp,LOCATION_EXTRA,0,1,1,nil,e,tp,tc,rk):GetFirst()
	if not sc then return nil end
	local mg=tc:GetOverlayGroup()
	if #mg>0 then Duel.Overlay(sc,mg) end
	sc:SetMaterial(Group.FromCards(tc))
	Duel.Overlay(sc,Group.FromCards(tc))
	if Duel.SpecialSummon(sc,SUMMON_TYPE_XYZ,tp,tp,false,false,POS_FACEUP)==0 then return nil end
	sc:CompleteProcedure()
	return sc
end

-- Mirar las 3 cartas superiores
function R.looktg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.GetFieldGroupCount(tp,LOCATION_DECK,0)>=3 end
end
function R.lookop(f) return function(e,tp)
	if Duel.GetFieldGroupCount(tp,LOCATION_DECK,0)<3 then return end
	Duel.ConfirmDecktop(tp,3)
	local g=Duel.GetDecktopGroup(tp,3)
	local sg=g:Filter(function(c) return f(c) and c:IsAbleToHand() end,nil)
	local n=3
	if #sg>0 then
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND)
		local tc=sg:Select(tp,1,1,nil)
		Duel.DisableShuffleCheck()
		Duel.SendtoHand(tc,nil,REASON_EFFECT)
		Duel.ConfirmCards(1-tp,tc)
		Duel.ShuffleHand(tp)
		n=2
	end
	Duel.MoveToDeckBottom(n,tp)
	Duel.SortDeckbottom(tp,tp,n)
end end
