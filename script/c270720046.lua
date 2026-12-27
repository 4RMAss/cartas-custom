local s,id=GetID()
local S=0x1e90
local REM=LOCATION_REMOVED
local DECK,HAND,GY,MZ,SZ=LOCATION_DECK,LOCATION_HAND,LOCATION_GRAVE,LOCATION_MZONE,LOCATION_SZONE
local function mh(c) return c:IsSetCard(S) end
local function mon(c) return mh(c) and c:IsMonster() end
local function fu(c) return c:IsFaceup() end
local function up(c) return c:IsLocation(MZ) or c:IsLocation(REM) end
local function known(c) return (not c:IsLocation(REM) or c:IsFaceup()) end
local function ex(tp,f,a,b,exc) return Duel.IsExistingMatchingCard(f,tp,a,b or 0,1,exc) end
local function pick(tp,f,a,b,msg,n,exc) Duel.Hint(HINT_SELECTMSG,tp,msg or HINTMSG_TARGET) return Duel.SelectMatchingCard(tp,f,tp,a,b or 0,1,n or 1,exc) end
local function banf(f) return function(c) return f(c) and known(c) and c:IsAbleToRemove() end end
local function thf(f) return function(c) return f(c) and known(c) and c:IsAbleToHand() end end
local function spf(e,tp,f) return function(c) return f(c) and known(c) and c:IsCanBeSpecialSummoned(e,0,tp,false,false) end end
local function banish(tp,f,a,b,exc) local g=pick(tp,banf(f),a,b,HINTMSG_REMOVE,1,exc) if #g>0 then return Duel.Remove(g,POS_FACEUP,REASON_EFFECT) end return 0 end
local function search(tp,f,loc) local g=pick(tp,thf(f),loc,0,HINTMSG_ATOHAND) if #g>0 then Duel.SendtoHand(g,nil,REASON_EFFECT) Duel.ConfirmCards(1-tp,g) end end
local function summon(e,tp,f,loc,n) local ft=math.min(n or 1,Duel.GetLocationCount(tp,MZ)) if ft<1 then return end if Duel.IsPlayerAffectedByEffect(tp,CARD_BLUEEYES_SPIRIT) then ft=1 end local g=pick(tp,spf(e,tp,f),loc,0,HINTMSG_SPSUMMON,ft) if #g>0 then Duel.SpecialSummon(g,0,tp,tp,false,false,POS_FACEUP) end end
local function cansum(e,tp,f,loc) return Duel.GetLocationCount(tp,MZ)>0 and ex(tp,spf(e,tp,f),loc) end
local function selfsum(e,tp,pos) local c=e:GetHandler() if c:IsRelateToEffect(e) then Duel.SpecialSummon(c,0,tp,tp,false,false,pos or POS_FACEUP) end end
local function canself(e,tp) return Duel.GetLocationCount(tp,MZ)>0 and e:GetHandler():IsCanBeSpecialSummoned(e,0,tp,false,false) end
local function gycost(f) return function(e,tp,eg,ep,ev,re,r,rp,chk) local function cf(c) return f(c) and c:IsAbleToRemoveAsCost() end if chk==0 then return ex(tp,cf,GY,0,e:GetHandler()) end local g=pick(tp,cf,GY,0,HINTMSG_REMOVE,1,e:GetHandler()) Duel.Remove(g,POS_FACEUP,REASON_COST) end end
local function handcost(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return ex(tp,Card.IsAbleToRemoveAsCost,HAND,0,e:GetHandler()) end local g=pick(tp,Card.IsAbleToRemoveAsCost,HAND,0,HINTMSG_REMOVE,1,e:GetHandler()) Duel.Remove(g,POS_FACEUP,REASON_COST) end
local function eff(c,t) local e=Effect.CreateEffect(c)
 e:SetType(t.type) if t.code then e:SetCode(t.code) end if t.range then e:SetRange(t.range) end
 if t.prop then e:SetProperty(t.prop) end if t.count then e:SetCountLimit(1,t.count) end if t.cat then e:SetCategory(t.cat) end
 if t.con then e:SetCondition(t.con) end if t.cost then e:SetCost(t.cost) end
 if t.check then local ck=t.check e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return ck(e,tp,eg,ep,ev,re,r,rp) end end) end
 if t.op then e:SetOperation(t.op) end if t.val then e:SetValue(t.val) end if t.tr then e:SetTargetRange(t.tr[1],t.tr[2]) end if t.tg then e:SetTarget(t.tg) end if t.desc then e:SetDescription(aux.Stringid(id,t.desc)) end
 c:RegisterEffect(e) return e end
local function on(c,code,count,check,op,t) t=t or {} t.type=EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O t.code=code t.count=count t.check=check t.op=op t.prop=EFFECT_FLAG_DELAY+EFFECT_FLAG_DAMAGE_STEP return eff(c,t) end
local function onsum(c,count,check,op,t) local e=on(c,EVENT_SUMMON_SUCCESS,count,check,op,t) local x=e:Clone() x:SetCode(EVENT_SPSUMMON_SUCCESS) c:RegisterEffect(x) end
local function onban(c,count,check,op,t) t=t or {} t.con=function(e) return e:GetHandler():IsFaceup() end return on(c,EVENT_REMOVE,count,check,op,t) end
local function ign(c,range,count,check,op,t) t=t or {} t.type=EFFECT_TYPE_IGNITION t.range=range t.count=count t.check=check t.op=op return eff(c,t) end
local function quick(c,count,check,op,t) t=t or {} t.type=EFFECT_TYPE_QUICK_O t.code=t.code or EVENT_FREE_CHAIN t.range=t.range or MZ t.count=count t.check=check t.op=op return eff(c,t) end
local function act(c,count,check,op,t) t=t or {} t.type=EFFECT_TYPE_ACTIVATE t.code=t.code or EVENT_FREE_CHAIN t.count=count t.check=check t.op=op return eff(c,t) end
local function handsum(c,con,count) eff(c,{type=EFFECT_TYPE_FIELD,code=EFFECT_SPSUMMON_PROC,prop=EFFECT_FLAG_UNCOPYABLE,range=HAND,count=count,con=function(e,c) if c==nil then return true end local tp=c:GetControler() return Duel.GetLocationCount(tp,MZ)>0 and con(tp) end}) end
local function hasban(tp) return ex(tp,function(c) return mon(c) and c:IsFaceup() end,REM) end
local function nban(tp) return Duel.GetMatchingGroupCount(function(c) return mon(c) and c:IsFaceup() end,tp,REM,0,nil) end
local function redirect(c) eff(c,{type=EFFECT_TYPE_SINGLE,code=EFFECT_BATTLE_DESTROY_REDIRECT,val=LOCATION_REMOVED}) end
local function boost(h,tc,code,v,reset) local x=Effect.CreateEffect(h) x:SetType(EFFECT_TYPE_SINGLE) x:SetCode(code) x:SetValue(v) x:SetReset(reset or (RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END)) tc:RegisterEffect(x) end
local function negate(h,tc) Duel.NegateRelatedChain(tc,RESET_TURN_SET) boost(h,tc,EFFECT_DISABLE,0) boost(h,tc,EFFECT_DISABLE_EFFECT,RESET_TURN_SET) end
local function ofu(tp) return ex(tp,fu,0,MZ) end
local function oppcard(tp,loc) return ex(tp,Card.IsAbleToRemove,0,loc) end
local function oppban(tp,loc) local g=pick(tp,Card.IsAbleToRemove,0,loc,HINTMSG_REMOVE) if #g>0 then Duel.HintSelection(g) Duel.Remove(g,POS_FACEUP,REASON_EFFECT) end end
local function tempban(h,tp,tc) if Duel.Remove(tc,0,REASON_EFFECT+REASON_TEMPORARY)>0 and tc:IsLocation(REM) then local x=Effect.CreateEffect(h) x:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS) x:SetCode(EVENT_PHASE+PHASE_END) x:SetCountLimit(1) x:SetLabelObject(tc) x:SetReset(RESET_PHASE+PHASE_END) x:SetOperation(function(e) Duel.ReturnToField(e:GetLabelObject()) end) Duel.RegisterEffect(x,tp) end end
function s.initial_effect(c)
local mt=function(c) return (c:IsLocation(MZ) or c:IsFacedown() or c:IsTrap()) and c:IsAbleToRemove() end
local function mtpick(tp) local g=pick(tp,mt,0,LOCATION_ONFIELD,HINTMSG_REMOVE) local tc=g:GetFirst() if tc and tc:IsLocation(SZ+LOCATION_FZONE) and not tc:IsTrap() then Duel.ConfirmCards(tp,g) return nil end return tc end
c:EnableReviveLimit()
local any=aux.FilterBoolFunctionEx(Card.IsSetCard,S)
Fusion.AddProcMix(c,true,true,270720009,function(c,fc,st,tp) return c:IsSetCard(S,fc,st,tp) and c:IsLevelAbove(5) end)
eff(c,{type=EFFECT_TYPE_SINGLE,code=EFFECT_UPDATE_ATTACK,prop=EFFECT_FLAG_SINGLE_RANGE,range=MZ,val=function(e,c) return nban(c:GetControler())*200 end})
ign(c,MZ,id,function(e,tp) return ex(tp,mt,0,LOCATION_ONFIELD) end,function(e,tp) local tc=mtpick(tp) if not tc then return end if Duel.Remove(tc,0,REASON_EFFECT+REASON_TEMPORARY)<1 or not tc:IsLocation(REM) then return end tc:RegisterFlagEffect(id,RESET_EVENT+RESETS_STANDARD,0,1)
 local n=0 local x=Effect.CreateEffect(e:GetHandler()) x:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS) x:SetCode(EVENT_PHASE+PHASE_STANDBY) x:SetCountLimit(1) x:SetLabelObject(tc)
 x:SetOperation(function(e) local t=e:GetLabelObject() if t:GetFlagEffect(id)==0 then e:Reset() return end n=n+1 if n>=2 then Duel.ReturnToField(t) e:Reset() end end) Duel.RegisterEffect(x,tp) end,{cat=CATEGORY_REMOVE})
end
