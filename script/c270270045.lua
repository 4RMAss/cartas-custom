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
-- Cartas que todavia pueden recibir un contador de Voltaje
local function vfilter(c)
 if not (c:IsFaceup() and c:IsCode(270270001,270270007,270270034)) then return false end
 local mx=c:IsCode(270270001) and 5 or 3
 return c:GetCounter(V)<mx and c:IsCanAddCounter(V,1)
end
local function addv(tp,n)
 local tc=Duel.GetFirstMatchingCard(vfilter,tp,LOCATION_ONFIELD,0,nil)
 if not tc then return 0 end
 local mx=tc:IsCode(270270001) and 5 or 3
 local k=math.min(n,mx-tc:GetCounter(V))
 tc:AddCounter(V,k)
 return k
end
local function par(c) return c:IsFaceup() and c:IsCanAddCounter(P,1) end
local function ray(c) return c:IsSetCard(SET) end
function s.initial_effect(c)
 c:EnableReviveLimit()
 Fusion.AddProcMix(c,true,true,270270010,aux.FilterBoolFunctionEx(Card.IsSetCard,SET))
 --Tus monstruos del arquetipo no se destruyen en batalla
 local e=Effect.CreateEffect(c); e:SetType(EFFECT_TYPE_FIELD); e:SetCode(EFFECT_INDESTRUCTABLE_BATTLE); e:SetRange(LOCATION_MZONE); e:SetTargetRange(LOCATION_MZONE,0); e:SetTarget(function(e,tc)return tc:IsSetCard(SET) end); e:SetValue(1); c:RegisterEffect(e)
 --Puede atacar en Posicion de Defensa (usa su DEF)
 local e1=Effect.CreateEffect(c); e1:SetType(EFFECT_TYPE_SINGLE); e1:SetCode(EFFECT_DEFENSE_ATTACK); e1:SetValue(1); c:RegisterEffect(e1)
 --Cambiar posicion; colocar 1 Voltaje
 local e2=Effect.CreateEffect(c); e2:SetCategory(CATEGORY_COUNTER); e2:SetType(EFFECT_TYPE_IGNITION); e2:SetRange(LOCATION_MZONE); e2:SetCountLimit(1,id); e2:SetCost(s.poscost); e2:SetTarget(s.postg); e2:SetOperation(s.posop); c:RegisterEffect(e2)
 --800 de dano tras atacar en Defensa
 local e3=Effect.CreateEffect(c); e3:SetCategory(CATEGORY_DAMAGE); e3:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_F); e3:SetCode(EVENT_DAMAGE_STEP_END); e3:SetCondition(s.dcon); e3:SetTarget(s.dtg); e3:SetOperation(s.dop); c:RegisterEffect(e3)
end
function s.poscost(e,tp,eg,ep,ev,re,r,rp,chk)
 local c=e:GetHandler()
 if chk==0 then return c:IsCanChangePosition() end
 Duel.ChangePosition(c,POS_FACEUP_DEFENSE,POS_FACEUP_DEFENSE,POS_FACEUP_ATTACK,POS_FACEUP_ATTACK)
end
function s.postg(e,tp,eg,ep,ev,re,r,rp,chk)
 if chk==0 then return Duel.IsExistingMatchingCard(vfilter,tp,LOCATION_ONFIELD,0,1,nil) end
 Duel.SetOperationInfo(0,CATEGORY_COUNTER,nil,1,0,V)
end
function s.posop(e,tp) addv(tp,1) end
function s.dcon(e,tp,eg,ep,ev,re,r,rp) local c=e:GetHandler(); return c:IsDefensePos() and (c==Duel.GetAttacker() or c==Duel.GetAttackTarget()) end
function s.dtg(e,tp,eg,ep,ev,re,r,rp,chk)
 if chk==0 then return true end
 Duel.SetOperationInfo(0,CATEGORY_DAMAGE,nil,0,1-tp,800)
end
function s.dop(e,tp) Duel.Damage(1-tp,800,REASON_EFFECT) end
