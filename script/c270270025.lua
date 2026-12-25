local s,id=GetID()
local SET=0x7F01
local V=0x1A1
local P=0x1A2
local function voltage(tp)
 local n=0
 local g=Duel.GetMatchingGroup(function(c) return c:IsFaceup() and (c:IsCode(270270001,270270007,270270034)) end,tp,LOCATION_ONFIELD,0,nil)
 for tc in aux.Next(g) do n=n+tc:GetCounter(V) end
 return n
end
local function removev(tp,n)
 if voltage(tp)<n then return false end
 local g=Duel.GetMatchingGroup(function(c) return c:IsFaceup() and (c:IsCode(270270001,270270007,270270034)) end,tp,LOCATION_ONFIELD,0,nil)
 for tc in aux.Next(g) do local k=math.min(n,tc:GetCounter(V)); if k>0 then tc:RemoveCounter(tp,V,k,REASON_COST); n=n-k end; if n==0 then return true end end
 return false
end
local function addv(tp,n)
 local g=Duel.GetMatchingGroup(function(c) return c:IsFaceup() and c:IsCode(270270001,270270007,270270034) end,tp,LOCATION_ONFIELD,0,nil)
 for tc in aux.Next(g) do local mx=tc:IsCode(270270001) and 5 or 3; local k=math.min(n,mx-tc:GetCounter(V)); if k>0 then tc:AddCounter(V,k); return k end end
 return 0
end
local function par(c) return c:IsFaceup() and c:IsCanAddCounter(P,1) end
local function ray(c) return c:IsSetCard(SET) end
function s.initial_effect(c)
 local e=Effect.CreateEffect(c); e:SetCategory(CATEGORY_EQUIP); e:SetType(EFFECT_TYPE_ACTIVATE); e:SetCode(EVENT_FREE_CHAIN); e:SetProperty(EFFECT_FLAG_CARD_TARGET); e:SetTarget(s.tg); e:SetOperation(s.op); c:RegisterEffect(e)
 local el=Effect.CreateEffect(c); el:SetType(EFFECT_TYPE_SINGLE); el:SetCode(EFFECT_EQUIP_LIMIT); el:SetProperty(EFFECT_FLAG_CANNOT_DISABLE); el:SetValue(function(e,tc) return s.filter(tc) end); c:RegisterEffect(el)
 local e1=Effect.CreateEffect(c); e1:SetType(EFFECT_TYPE_EQUIP); e1:SetCode(EFFECT_UPDATE_ATTACK); e1:SetValue(300); c:RegisterEffect(e1)
 local e2=e1:Clone(); e2:SetCode(EFFECT_UPDATE_DEFENSE); c:RegisterEffect(e2)
 local e3=Effect.CreateEffect(c); e3:SetCategory(CATEGORY_DAMAGE); e3:SetType(EFFECT_TYPE_FIELD|EFFECT_TYPE_TRIGGER_O); e3:SetCode(EVENT_BATTLED); e3:SetRange(LOCATION_SZONE); e3:SetCondition(s.dcon); e3:SetTarget(s.dtg); e3:SetOperation(s.dop); c:RegisterEffect(e3)
end
function s.filter(c) return c:IsFaceup() and c:IsSetCard(SET) and c:IsRace(RACE_THUNDER) and c:IsMonster() end
function s.tg(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
 if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(tp) and s.filter(chkc) end
 if chk==0 then return Duel.IsExistingTarget(s.filter,tp,LOCATION_MZONE,0,1,nil) end
 Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_EQUIP); Duel.SelectTarget(tp,s.filter,tp,LOCATION_MZONE,0,1,1,nil)
end
function s.op(e,tp)
 local c=e:GetHandler(); local tc=Duel.GetFirstTarget()
 if c:IsRelateToEffect(e) and tc and tc:IsRelateToEffect(e) and s.filter(tc) then Duel.Equip(tp,c,tc) end
end
function s.dcon(e,tp)
 local tc=e:GetHandler():GetEquipTarget(); local a=Duel.GetAttacker(); local d=Duel.GetAttackTarget()
 return tc and tc==a and d and d:IsControler(1-tp) and tc:IsControler(tp) and not tc:IsStatus(STATUS_BATTLE_DESTROYED)
end
function s.dtg(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return true end; Duel.SetTargetPlayer(1-tp); Duel.SetTargetParam(400); Duel.SetOperationInfo(0,CATEGORY_DAMAGE,nil,0,1-tp,400) end
function s.dop(e,tp) local p,d=Duel.GetChainInfo(0,CHAININFO_TARGET_PLAYER,CHAININFO_TARGET_PARAM); Duel.Damage(p,d,REASON_EFFECT) end
