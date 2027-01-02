-- Libreria comun de "Grimorio Estelar"
if Grimorio then return end
Grimorio={}
local G=Grimorio
G.SET=0x7e1      -- "Grimorio Estelar"
G.LIA_SET=0x7e2  -- "Lia"
G.LIA=738420001
G.SWAP=738420901 -- contador comun del cambio de forma

function G.C(n) return 738420000+n end

function G.IsLia(c) return c:IsCode(G.LIA) and c:IsMonster() end
function G.IsLiaFaceup(c) return c:IsFaceup() and c:IsSetCard(G.LIA_SET) and c:IsMonster() end
function G.IsBookSpell(c) return c:IsSetCard(G.SET) and c:IsSpell() end
function G.ControlsLia(tp) return Duel.IsExistingMatchingCard(G.IsLiaFaceup,tp,LOCATION_MZONE,0,1,nil) end

function G.SearchFilter(c) return G.IsBookSpell(c) and c:IsAbleToHand() end
function G.LiaSearch(c) return c:IsCode(G.LIA) and c:IsAbleToHand() end

-- efecto "anadir 1 carta que cumpla el filtro"
function G.thtg(filter,loc)
	return function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(filter,tp,loc,0,1,nil) end
		Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,loc)
	end
end
function G.thop(filter,loc)
	return function(e,tp,eg,ep,ev,re,r,rp)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND)
		local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(filter),tp,loc,0,1,1,nil)
		if #g>0 then
			Duel.SendtoHand(g,nil,REASON_EFFECT)
			Duel.ConfirmCards(1-tp,g)
		end
	end
end

-- "Su nombre se trata como Lia"
function G.TreatedAsLia(c,range)
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_SINGLE)
	e1:SetProperty(EFFECT_FLAG_SINGLE_RANGE+EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e1:SetCode(EFFECT_CHANGE_CODE)
	e1:SetRange(range)
	e1:SetValue(G.LIA)
	c:RegisterEffect(e1)
end

-- Invocacion por Fusion escrita a mano (las Magias son material)
local function zone_ok(c,tp,fc) return Duel.GetLocationCountFromEx(tp,tp,c,fc)>0 end
local function can_summon(fc,e,tp)
	return fc:IsCanBeSpecialSummoned(e,SUMMON_TYPE_FUSION,tp,false,false)
end
local function do_summon(e,tp,fc,mats,banish,info)
	fc:SetMaterial(mats)
	if banish then
		Duel.Remove(mats,POS_FACEUP,REASON_EFFECT+REASON_MATERIAL+REASON_FUSION)
	else
		Duel.SendtoGrave(mats,REASON_EFFECT+REASON_MATERIAL+REASON_FUSION)
	end
	Duel.BreakEffect()
	if Duel.SpecialSummonStep(fc,SUMMON_TYPE_FUSION,tp,tp,false,false,POS_FACEUP) then
		if info then info(fc) end
		Duel.SpecialSummonComplete()
		fc:CompleteProcedure()
	end
end

---------------- Magias elementales ----------------
local function mode_form(c,e,tp,code,mc)
	return c:IsCode(code) and can_summon(c,e,tp)
end
local function mode_lia(c,tp,fc)
	return G.IsLia(c) and c:IsAbleToGrave() and zone_ok(c,tp,fc)
end
function G.CanModeFuse(e,tp,formcode)
	local fc=Duel.GetFirstMatchingCard(mode_form,tp,LOCATION_EXTRA,0,nil,e,tp,formcode)
	return fc and Duel.IsExistingMatchingCard(mode_lia,tp,LOCATION_HAND+LOCATION_MZONE,0,1,nil,tp,fc)
end
-- eff = {tg=function(e,tp,chk,chkc), op=function(e,tp), property=..}
function G.ModeSpell(c,formcode,eff)
	local e1=Effect.CreateEffect(c)
	e1:SetDescription(aux.Stringid(c:GetOriginalCode(),0))
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_FREE_CHAIN)
	e1:SetHintTiming(0,TIMINGS_CHECK_MONSTER_E)
	e1:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return e:GetLabel()==1 and eff.chkc and eff.chkc(e,tp,chkc) end
		local b1=eff.tg(e,tp,0)
		local b2=G.CanModeFuse(e,tp,formcode)
		if chk==0 then return b1 or b2 end
		local id=e:GetHandler():GetOriginalCode()
		local op=Duel.SelectEffect(tp,{b1,aux.Stringid(id,0)},{b2,aux.Stringid(id,1)})
		e:SetLabel(op)
		if op==1 then
			e:SetCategory(eff.category or 0)
			e:SetProperty(eff.property or 0)
			eff.tg(e,tp,1)
		else
			e:SetCategory(CATEGORY_SPECIAL_SUMMON+CATEGORY_FUSION_SUMMON)
			e:SetProperty(0)
			Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_EXTRA)
		end
	end)
	e1:SetOperation(function(e,tp,eg,ep,ev,re,r,rp)
		if e:GetLabel()==1 then return eff.op(e,tp) end
		local h=e:GetHandler()
		if not h:IsRelateToEffect(e) then return end
		local fc=Duel.GetFirstMatchingCard(mode_form,tp,LOCATION_EXTRA,0,nil,e,tp,formcode)
		if not fc then return end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FMATERIAL)
		local g=Duel.SelectMatchingCard(tp,mode_lia,tp,LOCATION_HAND+LOCATION_MZONE,0,1,1,nil,tp,fc)
		if #g==0 then return end
		g:AddCard(h)
		h:CancelToGrave()
		do_summon(e,tp,fc,g,false)
	end)
	c:RegisterEffect(e1)
end

---------------- Formas finales ----------------
G.HINT={}
for i,n in ipairs({2,3,4,5,6,23,25,28,29,30}) do G.HINT[G.C(n)]=i-1 end
G.FINALS={[G.C(18)]={2,99,true},[G.C(19)]={2,2},[G.C(20)]={3,3},[G.C(34)]={2,99},[G.C(35)]={4,99}}
local function spell_mat(c,banish,exc)
	if c==exc or not (G.IsBookSpell(c) and c:IsNormalSpell()) then return false end
	if c:IsOnField() or c:IsLocation(LOCATION_HAND) or c:IsLocation(LOCATION_GRAVE) then
		if banish then return c:IsAbleToRemove() end
		return c:IsAbleToGrave()
	end
	return false
end
local function lia_mat(c,banish,tp,fc)
	if not G.IsLia(c) or (c:IsLocation(LOCATION_MZONE) and c:IsFacedown()) then return false end
	if banish and not c:IsAbleToRemove() then return false end
	if not banish and not c:IsAbleToGrave() then return false end
	return zone_ok(c,tp,fc)
end
local function locs(banish)
	local l=LOCATION_HAND+LOCATION_ONFIELD
	if banish then l=l+LOCATION_GRAVE end
	return l
end
local function spells_for(tp,banish,exc)
	return Duel.GetMatchingGroup(aux.NecroValleyFilter(spell_mat),tp,locs(banish),0,nil,banish,exc)
end
local function lias_for(tp,banish,fc)
	return Duel.GetMatchingGroup(aux.NecroValleyFilter(lia_mat),tp,banish and (LOCATION_HAND+LOCATION_MZONE+LOCATION_GRAVE) or (LOCATION_HAND+LOCATION_MZONE),0,nil,banish,tp,fc)
end
local function final_filter(c,e,tp,banish,exc)
	local spec=G.FINALS[c:GetOriginalCode()]
	if not spec or not can_summon(c,e,tp) then return false end
	local sg=spells_for(tp,banish,exc)
	local n=spec[3] and sg:GetClassCount(Card.GetCode) or #sg
	return n>=spec[1] and #lias_for(tp,banish,c)>0
end
function G.ConjunctionTG(banish)
	return function(e,tp,eg,ep,ev,re,r,rp,chk)
		local h=e:GetHandler()
		if chk==0 then return Duel.IsExistingMatchingCard(final_filter,tp,LOCATION_EXTRA,0,1,nil,e,tp,banish,h) end
		Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_EXTRA)
		if banish then Duel.SetPossibleOperationInfo(0,CATEGORY_REMOVE,nil,1,tp,LOCATION_GRAVE) end
	end
end
function G.ConjunctionOP(banish)
	return function(e,tp,eg,ep,ev,re,r,rp)
		local h=e:GetHandler()
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
		local fc=Duel.SelectMatchingCard(tp,final_filter,tp,LOCATION_EXTRA,0,1,1,nil,e,tp,banish,h):GetFirst()
		if not fc then return end
		local spec=G.FINALS[fc:GetOriginalCode()]
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FMATERIAL)
		local mats=lias_for(tp,banish,fc):Select(tp,1,1,nil)
		local sg=spells_for(tp,banish,h)
		local max=math.min(spec[2],#sg)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FMATERIAL)
		local chosen
		if spec[3] then
			chosen=aux.SelectUnselectGroup(sg,e,tp,spec[1],max,aux.dncheck,1,tp,HINTMSG_FMATERIAL)
		else
			chosen=sg:Select(tp,spec[1],max,nil)
		end
		if not chosen or #chosen<spec[1] then return end
		mats:Merge(chosen)
		local used={}
		for tc in chosen:Iter() do used[#used+1]=tc:GetCode() end
		do_summon(e,tp,fc,mats,banish,function(sc)
			-- recordar que Magias se usaron
			local id=sc:GetOriginalCode()
			for _,code in ipairs(used) do
				local idx=G.HINT[code]
				if idx and (id==G.C(18) or id==G.C(35)) then
					-- aviso en la carta, lo ven los dos jugadores
					sc:RegisterFlagEffect(code,RESET_EVENT|RESETS_STANDARD,EFFECT_FLAG_CLIENT_HINT,1,0,aux.Stringid(id,idx))
				else
					sc:RegisterFlagEffect(code,RESET_EVENT|RESETS_STANDARD,0,1)
				end
			end
			sc:RegisterFlagEffect(G.SWAP,RESET_EVENT|RESETS_STANDARD,0,1,#used)
		end)
	end
end

---------------- Efectos de las formas ----------------
-- con(c) indica si la carta c tiene ese efecto
local function selfcon(con) return function(e) return con(e:GetHandler()) end end
local function single(c,code,con,val)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_SINGLE)
	e:SetCode(code)
	e:SetCondition(selfcon(con))
	if val then e:SetValue(val) end
	c:RegisterEffect(e)
	return e
end
local function trigger(c,id,idx,con,extracon,forced,event,cat,tg,op,prop)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,idx))
	e:SetCategory(cat)
	e:SetType(EFFECT_TYPE_SINGLE+(forced and EFFECT_TYPE_TRIGGER_F or EFFECT_TYPE_TRIGGER_O))
	e:SetCode(event)
	e:SetProperty((prop or 0)+EFFECT_FLAG_DELAY)
	e:SetCondition(function(e,...) local h=e:GetHandler() return con(h) and (not extracon or extracon(e,...)) end)
	e:SetTarget(tg)
	e:SetOperation(op)
	c:RegisterEffect(e)
	return e
end
local function fusioned(e) return e:GetHandler():IsSummonType(SUMMON_TYPE_FUSION) end

G.FORM={}
-- Llama: Maga de Fuego
G.FORM[G.C(2)]=function(c,con)
	local id=G.C(7)
	local e=trigger(c,id,1,con,fusioned,false,EVENT_SPSUMMON_SUCCESS,CATEGORY_DESTROY,
		function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
			if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) end
			if chk==0 then return Duel.IsExistingTarget(aux.TRUE,tp,0,LOCATION_MZONE,1,nil) end
			Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
			local g=Duel.SelectTarget(tp,aux.TRUE,tp,0,LOCATION_MZONE,1,1,nil)
			Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,1,0,0)
		end,
		function(e,tp)
			local tc=Duel.GetFirstTarget()
			if tc and tc:IsRelateToEffect(e) then Duel.Destroy(tc,REASON_EFFECT) end
		end,EFFECT_FLAG_CARD_TARGET)
	e:SetCountLimit(1,id)
	local b=Effect.CreateEffect(c)
	b:SetDescription(aux.Stringid(id,2))
	b:SetCategory(CATEGORY_DAMAGE)
	b:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_F)
	b:SetCode(EVENT_BATTLE_DESTROYING)
	b:SetCondition(function(e,...) return con(e:GetHandler()) and aux.bdcon(e,...) end)
	b:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return true end
		Duel.SetOperationInfo(0,CATEGORY_DAMAGE,nil,0,1-tp,500)
	end)
	b:SetOperation(function(e,tp) Duel.Damage(1-tp,500,REASON_EFFECT) end)
	c:RegisterEffect(b)
end
-- Escarcha: Maga de Hielo
G.FORM[G.C(3)]=function(c,con)
	local id=G.C(8)
	local a=Effect.CreateEffect(c)
	a:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
	a:SetCode(EVENT_BE_BATTLE_TARGET)
	a:SetCondition(selfcon(con))
	a:SetOperation(function(e,tp)
		local at=Duel.GetAttacker()
		if at and at:IsRelateToBattle() and at:IsFaceup() then
			Duel.Hint(HINT_CARD,0,id)
			at:UpdateAttack(-500,RESET_EVENT|RESETS_STANDARD,e:GetHandler())
		end
	end)
	c:RegisterEffect(a)
	local function dfilter(c) return c:IsPosition(POS_FACEUP_ATTACK) and c:IsCanChangePosition() end
	local b=Effect.CreateEffect(c)
	b:SetDescription(aux.Stringid(id,1))
	b:SetCategory(CATEGORY_POSITION)
	b:SetType(EFFECT_TYPE_IGNITION)
	b:SetRange(LOCATION_MZONE)
	b:SetProperty(EFFECT_FLAG_CARD_TARGET)
	b:SetCountLimit(1)
	b:SetCondition(selfcon(con))
	b:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and dfilter(chkc) end
		if chk==0 then return Duel.IsExistingTarget(dfilter,tp,0,LOCATION_MZONE,1,nil) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_POSCHANGE)
		local g=Duel.SelectTarget(tp,dfilter,tp,0,LOCATION_MZONE,1,1,nil)
		Duel.SetOperationInfo(0,CATEGORY_POSITION,g,1,0,0)
	end)
	b:SetOperation(function(e,tp)
		local tc=Duel.GetFirstTarget()
		if tc and tc:IsRelateToEffect(e) and tc:IsPosition(POS_FACEUP_ATTACK) then
			Duel.ChangePosition(tc,POS_FACEUP_DEFENSE)
		end
	end)
	c:RegisterEffect(b)
end
-- Luz
G.FORM[G.C(4)]=function(c,con)
	local e=single(c,EFFECT_INDESTRUCTABLE_COUNT,con,function(e,re,r) return (r&REASON_BATTLE)~=0 end)
	e:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
	e:SetRange(LOCATION_MZONE)
	e:SetCountLimit(1)
end
-- Viento
G.FORM[G.C(5)]=function(c,con)
	single(c,EFFECT_DIRECT_ATTACK,con)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
	e:SetCode(EVENT_PRE_BATTLE_DAMAGE)
	e:SetCondition(function(e,tp,eg,ep)
		local h=e:GetHandler()
		return con(h) and ep~=tp and Duel.GetAttackTarget()==nil and h:GetEffectCount(EFFECT_DIRECT_ATTACK)<2
			and Duel.GetFieldGroupCount(tp,0,LOCATION_MZONE)>0
	end)
	e:SetOperation(function(e,tp,eg,ep,ev) Duel.ChangeBattleDamage(ep,ev//2) end)
	c:RegisterEffect(e)
end
-- Sombra
G.FORM[G.C(6)]=function(c,con)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_FIELD)
	e:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
	e:SetCode(EFFECT_CANNOT_ACTIVATE)
	e:SetRange(LOCATION_MZONE)
	e:SetTargetRange(0,1)
	e:SetCondition(function(e) local h=e:GetHandler() return con(h) and Duel.GetAttacker()==h end)
	e:SetValue(function(e,re) return re:IsHasType(EFFECT_TYPE_ACTIVATE) end)
	c:RegisterEffect(e)
end
-- Rayo
G.FORM[G.C(23)]=function(c,con) single(c,EFFECT_EXTRA_ATTACK_MONSTER,con,1) end
-- Tierra
G.FORM[G.C(25)]=function(c,con)
	local e=single(c,EFFECT_INDESTRUCTABLE_EFFECT,con,1)
	e:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
	e:SetRange(LOCATION_MZONE)
end
-- Agua
G.FORM[G.C(28)]=function(c,con)
	trigger(c,G.C(31),1,con,nil,true,EVENT_SPSUMMON_SUCCESS,CATEGORY_RECOVER,
		function(e,tp,eg,ep,ev,re,r,rp,chk)
			if chk==0 then return true end
			Duel.SetOperationInfo(0,CATEGORY_RECOVER,nil,0,tp,1000)
		end,
		function(e,tp) Duel.Recover(tp,1000,REASON_EFFECT) end)
end
-- Trueno
G.FORM[G.C(29)]=function(c,con) single(c,EFFECT_PIERCE,con) end
-- Tiempo
G.FORM[G.C(30)]=function(c,con)
	trigger(c,G.C(33),1,con,nil,false,EVENT_SPSUMMON_SUCCESS,CATEGORY_TOHAND,
		function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
			if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsAbleToHand() end
			if chk==0 then return Duel.IsExistingTarget(Card.IsAbleToHand,tp,LOCATION_MZONE,LOCATION_MZONE,1,nil) end
			Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_RTOHAND)
			local g=Duel.SelectTarget(tp,Card.IsAbleToHand,tp,LOCATION_MZONE,LOCATION_MZONE,1,1,nil)
			Duel.SetOperationInfo(0,CATEGORY_TOHAND,g,1,0,0)
		end,
		function(e,tp)
			local tc=Duel.GetFirstTarget()
			if tc and tc:IsRelateToEffect(e) then Duel.SendtoHand(tc,nil,REASON_EFFECT) end
		end,EFFECT_FLAG_CARD_TARGET)
end

-- Forma basica
function G.BasicForm(c,spell)
	c:EnableReviveLimit()
	local e0=Effect.CreateEffect(c)
	e0:SetType(EFFECT_TYPE_SINGLE)
	e0:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e0:SetCode(EFFECT_SPSUMMON_CONDITION)
	e0:SetValue(function(e,se,sp,st)
		return (st&SUMMON_TYPE_FUSION)==SUMMON_TYPE_FUSION and se~=nil and se:GetHandler():IsCode(spell)
	end)
	c:RegisterEffect(e0)
	G.FORM[spell](c,aux.TRUE)
	local function lia(c,e,tp) return c:IsCode(G.LIA) and c:IsCanBeSpecialSummoned(e,0,tp,false,false) end
	local e1=Effect.CreateEffect(c)
	e1:SetDescription(aux.Stringid(c:GetOriginalCode(),0))
	e1:SetCategory(CATEGORY_SPECIAL_SUMMON)
	e1:SetType(EFFECT_TYPE_IGNITION)
	e1:SetRange(LOCATION_MZONE)
	e1:SetCountLimit(1,G.SWAP)
	e1:SetCost(function(e,tp,eg,ep,ev,re,r,rp,chk)
		local h=e:GetHandler()
		if chk==0 then return h:IsAbleToExtraAsCost() and Duel.GetMZoneCount(tp,h)>0 end
		Duel.SendtoDeck(h,nil,SEQ_DECKTOP,REASON_COST)
	end)
	e1:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(lia,tp,LOCATION_GRAVE,0,1,nil,e,tp) end
		Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_GRAVE)
	end)
	e1:SetOperation(function(e,tp)
		if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
		local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(lia),tp,LOCATION_GRAVE,0,1,1,nil,e,tp)
		if #g>0 then Duel.SpecialSummon(g,0,tp,tp,false,false,POS_FACEUP) end
	end)
	c:RegisterEffect(e1)
end

-- Forma final: solo por Fusion (se puede revivir despues)
function G.FinalForm(c)
	c:EnableReviveLimit()
	local e0=Effect.CreateEffect(c)
	e0:SetType(EFFECT_TYPE_SINGLE)
	e0:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e0:SetCode(EFFECT_SPSUMMON_CONDITION)
	e0:SetValue(function(e,se,sp,st)
		return not e:GetHandler():IsLocation(LOCATION_EXTRA) or (st&SUMMON_TYPE_FUSION)==SUMMON_TYPE_FUSION
	end)
	c:RegisterEffect(e0)
end
-- gana los efectos de las formas segun las Magias usadas
function G.Inherit(c)
	for _,n in ipairs({2,3,4,5,6,23,25,28,29,30}) do
		local code=G.C(n)
		G.FORM[code](c,function(h) return h:GetFlagEffect(code)>0 end)
	end
end
