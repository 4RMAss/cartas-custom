local s,id=GetID()
local SET=0x7F01
local P=0x1A2
function s.initial_effect(c)
 local e=Effect.CreateEffect(c)
 e:SetCategory(CATEGORY_COUNTER+CATEGORY_ATKCHANGE+CATEGORY_DEFCHANGE)
 e:SetType(EFFECT_TYPE_ACTIVATE)
 e:SetCode(EVENT_FREE_CHAIN)
 e:SetProperty(EFFECT_FLAG_CARD_TARGET)
 e:SetCondition(s.con)
 e:SetTarget(s.tg)
 e:SetOperation(s.op)
 c:RegisterEffect(e)
 -- Permite activar esta Trampa desde la mano bajo la condición indicada.
 local eh=Effect.CreateEffect(c)
 eh:SetType(EFFECT_TYPE_SINGLE)
 eh:SetCode(EFFECT_TRAP_ACT_IN_HAND)
 eh:SetCondition(s.handcon)
 c:RegisterEffect(eh)
end
function s.handcon(e)
 local tp=e:GetHandlerPlayer()
 local fc=Duel.GetFieldCard(tp,LOCATION_FZONE,0)
 return fc~=nil and fc:IsFaceup() and fc:IsCode(270270001)
  and Duel.GetFieldGroupCount(tp,0,LOCATION_MZONE)>=3
end
function s.con(e,tp)
 return Duel.IsExistingMatchingCard(s.rayfilter,tp,LOCATION_MZONE,0,1,nil)
end
function s.rayfilter(c)
 return c:IsFaceup() and c:IsSetCard(SET)
end
function s.filter(c)
 return c:IsFaceup() and c:IsLocation(LOCATION_MZONE)
end
function s.tg(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
 if chkc then return s.filter(chkc) end
 if chk==0 then return Duel.IsExistingTarget(s.filter,tp,LOCATION_MZONE,LOCATION_MZONE,1,nil) end
 Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
 Duel.SelectTarget(tp,s.filter,tp,LOCATION_MZONE,LOCATION_MZONE,1,1,nil)
end
function s.op(e,tp)
 local tc=Duel.GetFirstTarget()
 if not tc or not tc:IsRelateToEffect(e) or not s.filter(tc) then return end
 -- Permit the counter on the selected monster independently of this Spell/Trap.
 tc:EnableCounterPermit(P)
 if not tc:IsCanAddCounter(P,1) then return end
 tc:AddCounter(P,1)
 local g=Duel.GetMatchingGroup(Card.IsFaceup,tp,0,LOCATION_MZONE,nil)
 for sc in aux.Next(g) do
  if sc~=tc then
   local e1=Effect.CreateEffect(e:GetHandler())
   e1:SetType(EFFECT_TYPE_SINGLE)
   e1:SetCode(EFFECT_UPDATE_ATTACK)
   e1:SetValue(-500)
   e1:SetReset(RESET_EVENT|RESETS_STANDARD|RESET_PHASE|PHASE_END)
   sc:RegisterEffect(e1)
   if not sc:IsType(TYPE_LINK) then
    local e2=e1:Clone()
    e2:SetCode(EFFECT_UPDATE_DEFENSE)
    sc:RegisterEffect(e2)
   end
  end
 end
end
