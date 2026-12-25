-- Subestación Rayonix | RAYX-ES001 | ID 270270001
local s,id=GetID()
local SET_RAYONIX=0x7F01
local COUNTER_VOLTAGE=0x1A1
local COUNTER_PARALYSIS=0x1A2
local RED_ID=270270007
local function voltage_cards(tp)
 local g=Group.CreateGroup()
 local a=Duel.GetMatchingGroup(function(c) return c:IsFaceup() and c:IsCode(id) end,tp,LOCATION_FZONE,0,nil)
 local b=Duel.GetMatchingGroup(function(c) return c:IsFaceup() and c:IsCode(RED_ID,270270034) end,tp,LOCATION_SZONE,0,nil)
 g:Merge(a); g:Merge(b); return g
end
local function voltage_count(tp)
 local n=0
 for tc in aux.Next(voltage_cards(tp)) do n=n+tc:GetCounter(COUNTER_VOLTAGE) end
 return n
end
local function remove_voltage(tp,n)
 if voltage_count(tp)<n then return false end
 local left=n
 -- Prefer Subestación, then Red de Inducción; all counters are one shared resource.
 -- Avoid Group:Sort: unavailable in some Android EDOPro builds.
 -- Remove from Subestacion first, then from Red de Induccion.
 local field=Duel.GetMatchingGroup(function(c) return c:IsFaceup() and c:IsCode(id) end,tp,LOCATION_FZONE,0,nil)
 local red=Duel.GetMatchingGroup(function(c) return c:IsFaceup() and c:IsCode(RED_ID,270270034) end,tp,LOCATION_SZONE,0,nil)
 for tc in aux.Next(field) do
  local take=math.min(left,tc:GetCounter(COUNTER_VOLTAGE))
  if take>0 then tc:RemoveCounter(tp,COUNTER_VOLTAGE,take,REASON_COST) left=left-take end
  if left==0 then break end
 end
 if left>0 then
  for tc in aux.Next(red) do
   local take=math.min(left,tc:GetCounter(COUNTER_VOLTAGE))
   if take>0 then tc:RemoveCounter(tp,COUNTER_VOLTAGE,take,REASON_COST) left=left-take end
   if left==0 then break end
  end
 end
 return left==0
end
local function add_voltage(tp,n)
 local sc=Duel.GetFieldCard(tp,LOCATION_FZONE,0)
 if sc and sc:IsFaceup() and sc:IsCode(id) then
  local take=math.min(n,5-sc:GetCounter(COUNTER_VOLTAGE))
  if take>0 then sc:AddCounter(COUNTER_VOLTAGE,take) end
  return take
 end
 local red=Duel.GetMatchingGroup(Card.IsFaceup,tp,LOCATION_SZONE,0,nil)
 for tc in aux.Next(red) do
  if tc:IsCode(RED_ID,270270034) then
   local take=math.min(n,3-tc:GetCounter(COUNTER_VOLTAGE))
   if take>0 then tc:AddCounter(COUNTER_VOLTAGE,take) end
   return take
  end
 end
 return 0
end
function s.initial_effect(c)
 -- Allow this Field Spell to receive Voltage Counters, with a maximum of 5.
 c:EnableCounterPermit(COUNTER_VOLTAGE)
 c:SetCounterLimit(COUNTER_VOLTAGE,5)
 -- Manual activation procedure for EDOPro builds without AddFieldSpellProcedure.
 local act=Effect.CreateEffect(c)
 act:SetType(EFFECT_TYPE_ACTIVATE)
 act:SetCode(EVENT_FREE_CHAIN)
 c:RegisterEffect(act)
 -- +300 ATK/DEF for controlled Thunder monsters and Rayonix monsters.
 local e0=Effect.CreateEffect(c)
 e0:SetType(EFFECT_TYPE_FIELD)
 e0:SetCode(EFFECT_UPDATE_ATTACK)
 e0:SetRange(LOCATION_FZONE)
 e0:SetTargetRange(LOCATION_MZONE,0)
 e0:SetTarget(function(e,tc) return tc:IsRace(RACE_THUNDER) or tc:IsSetCard(SET_RAYONIX) end)
 e0:SetValue(300)
 c:RegisterEffect(e0)
 local e0b=e0:Clone(); e0b:SetCode(EFFECT_UPDATE_DEFENSE); c:RegisterEffect(e0b)
 -- Efectos globales de Parálisis para cualquier monstruo boca arriba.
 local ep1=Effect.CreateEffect(c)
 ep1:SetType(EFFECT_TYPE_FIELD)
 ep1:SetCode(EFFECT_UPDATE_ATTACK)
 ep1:SetRange(LOCATION_FZONE)
 ep1:SetTargetRange(LOCATION_MZONE,LOCATION_MZONE)
 ep1:SetTarget(function(e,tc) return tc:IsFaceup() and tc:GetCounter(COUNTER_PARALYSIS)>=1 end)
 ep1:SetValue(-300)
 c:RegisterEffect(ep1)
 local ep2=ep1:Clone()
 ep2:SetCode(EFFECT_UPDATE_DEFENSE)
 c:RegisterEffect(ep2)
 -- 1+ contador: no puede cambiar manualmente su posición de batalla.
 local ep3=Effect.CreateEffect(c)
 ep3:SetType(EFFECT_TYPE_FIELD)
 ep3:SetCode(EFFECT_CANNOT_CHANGE_POSITION)
 ep3:SetRange(LOCATION_FZONE)
 ep3:SetTargetRange(LOCATION_MZONE,LOCATION_MZONE)
 ep3:SetTarget(function(e,tc) return tc:IsFaceup() and tc:GetCounter(COUNTER_PARALYSIS)>=1 end)
 c:RegisterEffect(ep3)
 -- 2+ contadores: no puede atacar.
 local ep4=Effect.CreateEffect(c)
 ep4:SetType(EFFECT_TYPE_FIELD)
 ep4:SetCode(EFFECT_CANNOT_ATTACK)
 ep4:SetRange(LOCATION_FZONE)
 ep4:SetTargetRange(LOCATION_MZONE,LOCATION_MZONE)
 ep4:SetTarget(function(e,tc) return tc:IsFaceup() and tc:GetCounter(COUNTER_PARALYSIS)>=2 end)
 c:RegisterEffect(ep4)
 -- 3+ contadores: no puede activar efectos de monstruo en el Campo.
 local ep5=Effect.CreateEffect(c)
 ep5:SetType(EFFECT_TYPE_FIELD)
 ep5:SetCode(EFFECT_CANNOT_ACTIVATE)
 ep5:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
 ep5:SetRange(LOCATION_FZONE)
 ep5:SetTargetRange(1,1)
 ep5:SetValue(s.aclimit)
 c:RegisterEffect(ep5)
 -- Thunder monsters summoned by this controller add a Voltage Counter (max 5).
 local e1=Effect.CreateEffect(c)
 e1:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
 e1:SetCode(EVENT_SUMMON_SUCCESS)
 e1:SetRange(LOCATION_FZONE)
 e1:SetOperation(s.addop); c:RegisterEffect(e1)
 local e1b=e1:Clone(); e1b:SetCode(EVENT_SPSUMMON_SUCCESS); c:RegisterEffect(e1b)
 -- Rayonix: habilita Contadores de Parálisis en monstruos boca arriba de ambos lados.
 local ep=Effect.CreateEffect(c)
 ep:SetType(EFFECT_TYPE_FIELD)
 ep:SetCode(EFFECT_COUNTER_PERMIT+0x1A2)
 ep:SetRange(LOCATION_FZONE)
 ep:SetTargetRange(LOCATION_MZONE,LOCATION_MZONE)
 ep:SetTarget(function(e,tc) return tc:IsFaceup() end)
 c:RegisterEffect(ep)
 -- Once per turn: remove one Voltage Counter and place a Paralysis Counter.
 local e2=Effect.CreateEffect(c)
 e2:SetDescription(aux.Stringid(id,0))
 e2:SetCategory(CATEGORY_COUNTER)
 e2:SetType(EFFECT_TYPE_IGNITION)
 e2:SetRange(LOCATION_FZONE)
 e2:SetProperty(EFFECT_FLAG_CARD_TARGET)
 e2:SetCountLimit(1,id)
 e2:SetTarget(s.ptg); e2:SetOperation(s.pop); c:RegisterEffect(e2)
 -- Replace destruction of this card by an opponent's card effect:
 -- remove exactly 2 Voltage Counters from this card instead.
 local e3=Effect.CreateEffect(c)
 e3:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
 e3:SetCode(EFFECT_DESTROY_REPLACE)
 e3:SetRange(LOCATION_FZONE)
 e3:SetTarget(s.reptg)
 e3:SetValue(s.repval)
 e3:SetOperation(s.repop)
 c:RegisterEffect(e3)
end
function s.aclimit(e,re,tp)
 local rc=re:GetHandler()
 return re:IsActiveType(TYPE_MONSTER) and rc and rc:IsLocation(LOCATION_MZONE)
  and rc:IsFaceup() and rc:GetCounter(COUNTER_PARALYSIS)>=3
end
function s.addop(e,tp,eg,ep,ev,re,r,rp)
 local ct=eg:FilterCount(function(tc) return tc:IsControler(tp) and tc:IsRace(RACE_THUNDER) end,nil)
 local c=e:GetHandler()
 if ct>0 and c:IsFaceup() and c:GetCounter(COUNTER_VOLTAGE)<5 and c:IsCanAddCounter(COUNTER_VOLTAGE,1) then
  add_voltage(tp,math.min(ct,5-c:GetCounter(COUNTER_VOLTAGE)))
 end
end
-- Any face-up opponent monster is a legal target. Grant its counter permit
-- explicitly at resolution, then place the counter.
function s.pfilter(c) return c:IsFaceup() end
function s.ptg(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
 if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and s.pfilter(chkc) end
 if chk==0 then return voltage_count(tp)>0 and Duel.IsExistingTarget(s.pfilter,tp,0,LOCATION_MZONE,1,nil) end
 Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP); Duel.SelectTarget(tp,s.pfilter,tp,0,LOCATION_MZONE,1,1,nil)
 Duel.SetOperationInfo(0,CATEGORY_COUNTER,nil,1,1-tp,LOCATION_MZONE)
end
function s.pop(e,tp,eg,ep,ev,re,r,rp)
 if not remove_voltage(tp,1) then return end
 local tc=Duel.GetFirstTarget()
 if tc and tc:IsRelateToEffect(e) and tc:IsFaceup() then
  tc:EnableCounterPermit(COUNTER_PARALYSIS,LOCATION_MZONE)
  tc:AddCounter(COUNTER_PARALYSIS,1)
 end
end
function s.repval(e,rc)
 local c=e:GetHandler()
 return rc==c and c:IsReason(REASON_EFFECT) and not c:IsReason(REASON_REPLACE)
end
function s.reptg(e,tp,eg,ep,ev,re,r,rp,chk)
 local c=e:GetHandler()
 if chk==0 then
  return eg:IsContains(c) and c:IsReason(REASON_EFFECT) and rp==1-tp
   and not c:IsReason(REASON_REPLACE) and c:GetCounter(COUNTER_VOLTAGE)>=2
 end
 return Duel.SelectEffectYesNo(tp,c,96)
end
function s.repop(e,tp,eg,ep,ev,re,r,rp)
 local c=e:GetHandler()
 if c:GetCounter(COUNTER_VOLTAGE)>=2 then
  c:RemoveCounter(tp,COUNTER_VOLTAGE,2,REASON_EFFECT)
 end
end
