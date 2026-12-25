local s,id=GetID()
function s.initial_effect(c)

do local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_ACTIVATE) e:SetCode(EVENT_FREE_CHAIN) c:RegisterEffect(e) for _,code in ipairs({EFFECT_UPDATE_ATTACK,EFFECT_UPDATE_DEFENSE}) do local x=Effect.CreateEffect(c) x:SetType(EFFECT_TYPE_FIELD) x:SetCode(code) x:SetRange(LOCATION_FZONE) x:SetTargetRange(LOCATION_MZONE,LOCATION_MZONE) x:SetTarget(function(e,c) return c:IsSetCard(0x1e90) end) x:SetValue(300) c:RegisterEffect(x) end end

do local e=Effect.CreateEffect(c)
e:SetDescription(aux.Stringid(id,0))
e:SetType(EFFECT_TYPE_IGNITION)
e:SetCode(EVENT_FREE_CHAIN)
e:SetRange(LOCATION_FZONE)
e:SetCountLimit(1)
e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(function(c) return c:IsCode(270720019) and c:IsAbleToHand() end,tp,LOCATION_GRAVE,0,1,nil) end end)
e:SetCost(function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(Card.IsDiscardable,tp,LOCATION_HAND,0,1,nil) end Duel.DiscardHand(tp,Card.IsDiscardable,1,1,REASON_COST+REASON_DISCARD) end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) local g=Duel.SelectMatchingCard(tp,function(c) return c:IsCode(270720019) and c:IsAbleToHand() end,tp,LOCATION_GRAVE,0,1,1,nil) if #g>0 then Duel.SendtoHand(g,nil,REASON_EFFECT) end end)
c:RegisterEffect(e) end


do local e=Effect.CreateEffect(c)
e:SetDescription(aux.Stringid(id,1))
e:SetType(EFFECT_TYPE_IGNITION)
e:SetCode(EVENT_FREE_CHAIN)
e:SetRange(LOCATION_FZONE)
e:SetCountLimit(1)
e:SetProperty(EFFECT_FLAG_CARD_TARGET)
e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk,chkc) local f=function(c) return c:IsFaceup() end if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and f(chkc) end if chk==0 then return Duel.IsExistingTarget(f,tp,0,LOCATION_MZONE,1,nil) end Duel.SelectTarget(tp,f,tp,0,LOCATION_MZONE,1,1,nil) end)
e:SetOperation(function(e,tp,eg,ep,ev,re,r,rp) local tc=Duel.GetFirstTarget() if tc and tc:IsRelateToEffect(e) and tc:IsFaceup() then local x=Effect.CreateEffect(e:GetHandler()) x:SetType(EFFECT_TYPE_SINGLE) x:SetCode(EFFECT_CHANGE_ATTRIBUTE) x:SetValue(Duel.AnnounceAttribute(tp,1,0x7f)) x:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END) tc:RegisterEffect(x)  end end)
c:RegisterEffect(e) end

local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_SINGLE) e:SetCode(EFFECT_INDESTRUCTABLE_COUNT) e:SetProperty(EFFECT_FLAG_SINGLE_RANGE) e:SetRange(LOCATION_FZONE) e:SetCountLimit(1) e:SetValue(function(e,re,r,rp) return (r&REASON_EFFECT)~=0 and rp==1-e:GetHandlerPlayer() end) c:RegisterEffect(e)
end
