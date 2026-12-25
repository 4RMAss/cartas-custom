-- Dr. Voltio, Bobina Rayonix | ES014
local s,id=GetID()
local V=0x1A1
local P=0x1A2

-- Cuenta los Contadores de Voltaje de Subestacion y Red de Induccion.
local function vc(tp)
    local g=Duel.GetMatchingGroup(function(tc)
        return tc:IsFaceup() and (tc:IsCode(270270001,270270007,270270034))
    end,tp,LOCATION_FZONE+LOCATION_SZONE,0,nil)
    local n=0
    for tc in aux.Next(g) do n=n+tc:GetCounter(V) end
    return n
end

-- Retira los contadores de uno en uno, permitiendo repartir el coste
-- entre Subestacion Rayonix y Red de Induccion.
local function rv(tp,n)
    for i=1,n do
        local g=Duel.GetMatchingGroup(function(tc)
            return tc:IsFaceup() and (tc:IsCode(270270001,270270007,270270034)) and tc:GetCounter(V)>0
        end,tp,LOCATION_FZONE+LOCATION_SZONE,0,nil)
        if #g==0 then return false end
        Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_REMOVE)
        local tc=g:Select(tp,1,1,nil):GetFirst()
        if not tc or not tc:RemoveCounter(tp,V,1,REASON_COST) then return false end
    end
    return true
end

function s.initial_effect(c)
    -- Procedimiento basado en el metodo usado por Dr. Crono-Rayo Rayonix.
    local e1=Effect.CreateEffect(c)
    e1:SetType(EFFECT_TYPE_FIELD)
    e1:SetCode(EFFECT_SPSUMMON_PROC)
    e1:SetProperty(EFFECT_FLAG_UNCOPYABLE)
    e1:SetRange(LOCATION_HAND)
    e1:SetCondition(function(e,sc)
        if sc==nil then return true end
        return sc:IsLocation(LOCATION_HAND) and vc(sc:GetControler())>=2
    end)
    e1:SetOperation(function(e,tp,eg,ep,ev,re,r,rp,sc)
        rv(sc:GetControler(),2)
    end)
    c:RegisterEffect(e1)
 local e2=Effect.CreateEffect(c); e2:SetCategory(CATEGORY_COUNTER); e2:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O); e2:SetCode(EVENT_SUMMON_SUCCESS); e2:SetProperty(EFFECT_FLAG_DELAY); e2:SetCountLimit(1,id); e2:SetTarget(s.ptg); e2:SetOperation(s.pop); c:RegisterEffect(e2)
 local e3=e2:Clone(); e3:SetCode(EVENT_SPSUMMON_SUCCESS); c:RegisterEffect(e3)
 local e4=Effect.CreateEffect(c); e4:SetType(EFFECT_TYPE_SINGLE); e4:SetCode(EFFECT_UPDATE_ATTACK); e4:SetValue(s.atk); c:RegisterEffect(e4)
end
-- Puede seleccionar cualquier monstruo boca arriba del adversario.
function s.pf(c) return c:IsFaceup() end
function s.ptg(e,tp,eg,ep,ev,re,r,rp,chk)
    if chk==0 then return Duel.IsExistingTarget(s.pf,tp,0,LOCATION_MZONE,1,nil) end
    Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
    Duel.SelectTarget(tp,s.pf,tp,0,LOCATION_MZONE,1,1,nil)
    Duel.SetOperationInfo(0,CATEGORY_COUNTER,nil,1,1-tp,LOCATION_MZONE)
end
function s.pop(e,tp,eg,ep,ev,re,r,rp)
    local tc=Duel.GetFirstTarget()
    if tc and tc:IsRelateToEffect(e) and tc:IsFaceup() then
        -- Concede al monstruo seleccionado permiso para recibir el Contador de Parálisis.
        tc:EnableCounterPermit(P)
        tc:AddCounter(P,1)
    end
end
function s.atk(e,c) local g=Duel.GetMatchingGroup(function(tc)return tc:IsFaceup() and tc:GetCounter(P)>0 end,0,LOCATION_MZONE,LOCATION_MZONE,nil); return #g*200 end
