-- Tigre Voltaico Rayonix, Bestia de Laboratorio | RAYX-ES016
-- Procedimiento de Invocacion Especial desde la mano: Sacrifica 1 monstruo Rayonix.
-- Recompensa: si controlas Subestacion Rayonix, destruye 1 M/T Colocada adversaria.
local s,id=GetID()

function s.initial_effect(c)
    -- Invocacion Especial propia desde la mano usando 1 monstruo Rayonix como Tributo.
    local e1=Effect.CreateEffect(c)
    e1:SetDescription(aux.Stringid(id,0))
    e1:SetType(EFFECT_TYPE_FIELD)
    e1:SetCode(EFFECT_SPSUMMON_PROC)
    e1:SetProperty(EFFECT_FLAG_UNCOPYABLE)
    e1:SetRange(LOCATION_HAND)
    e1:SetCondition(s.spcon)
    e1:SetOperation(s.spop)
    e1:SetValue(SUMMON_TYPE_SPECIAL)
    c:RegisterEffect(e1)

    -- Recompensa al ser Invocado mediante este procedimiento.
    local e2=Effect.CreateEffect(c)
    e2:SetCategory(CATEGORY_DESTROY)
    e2:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O)
    e2:SetCode(EVENT_SPSUMMON_SUCCESS)
    e2:SetProperty(EFFECT_FLAG_DELAY)
    e2:SetCountLimit(1,id)
    e2:SetCondition(s.descon)
    e2:SetTarget(s.destg)
    e2:SetOperation(s.desop)
    c:RegisterEffect(e2)

    -- Perforacion contra monstruos con Contadores de Paralisis.
    local e3=Effect.CreateEffect(c)
    e3:SetType(EFFECT_TYPE_SINGLE)
    e3:SetCode(EFFECT_PIERCE)
    e3:SetCondition(s.piercecon)
    c:RegisterEffect(e3)
end

function s.rayonixfilter(c)
    return c:IsSetCard(0x7F01) and c:IsReleasable()
end

function s.spcon(e,c)
    if c==nil then return true end
    local tp=c:GetControler()
    return Duel.GetLocationCount(tp,LOCATION_MZONE)>0
        and Duel.IsExistingMatchingCard(s.rayonixfilter,tp,LOCATION_MZONE,0,1,nil)
end

function s.spop(e,tp,eg,ep,ev,re,r,rp,c)
    Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_RELEASE)
    local g=Duel.SelectMatchingCard(tp,s.rayonixfilter,tp,LOCATION_MZONE,0,1,1,nil)
    if #g==1 then
        Duel.Release(g,REASON_COST)
        -- Marcador temporal para que la recompensa solo se aplique a este procedimiento.
        c:RegisterFlagEffect(id,RESET_PHASE+PHASE_END,0,1)
    end
end

function s.subfilter(c)
    return c:IsFaceup() and c:IsCode(270270001)
end

function s.setfilter(c)
    return c:IsFacedown() and c:IsSpellTrap() and c:IsDestructable()
end

function s.descon(e,tp,eg,ep,ev,re,r,rp)
    local c=e:GetHandler()
    return c:GetFlagEffect(id)>0
        and Duel.IsExistingMatchingCard(s.subfilter,tp,LOCATION_FZONE,0,1,nil)
        and Duel.IsExistingMatchingCard(s.setfilter,tp,0,LOCATION_SZONE,1,nil)
end

function s.destg(e,tp,eg,ep,ev,re,r,rp,chk)
    if chk==0 then
        return Duel.IsExistingMatchingCard(s.subfilter,tp,LOCATION_FZONE,0,1,nil)
            and Duel.IsExistingMatchingCard(s.setfilter,tp,0,LOCATION_SZONE,1,nil)
    end
    Duel.SetOperationInfo(0,CATEGORY_DESTROY,nil,1,1-tp,LOCATION_SZONE)
end

function s.desop(e,tp,eg,ep,ev,re,r,rp)
    if not Duel.IsExistingMatchingCard(s.subfilter,tp,LOCATION_FZONE,0,1,nil) then return end
    Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
    local g=Duel.SelectMatchingCard(tp,s.setfilter,tp,0,LOCATION_SZONE,1,1,nil)
    if #g>0 then Duel.Destroy(g,REASON_EFFECT) end
    e:GetHandler():ResetFlagEffect(id)
end

function s.piercecon(e)
    local bt=e:GetHandler():GetBattleTarget()
    return bt and bt:GetCounter(0x1A2)>0
end
