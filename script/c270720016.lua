local s,id=GetID()
function s.initial_effect(c)

local e=Effect.CreateEffect(c)
e:SetType(EFFECT_TYPE_SINGLE)
e:SetCode(EFFECT_UPDATE_ATTACK)
e:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
e:SetRange(LOCATION_MZONE)
e:SetCondition(function(e) local c=e:GetHandler() local bc=c:GetBattleTarget() return Duel.GetCurrentPhase()==PHASE_DAMAGE_CAL and bc and bc:IsAttribute(ATTRIBUTE_LIGHT) end)
e:SetValue(300)
c:RegisterEffect(e)

do local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_FIELD) e:SetCode(EFFECT_CANNOT_ACTIVATE) e:SetRange(LOCATION_MZONE) e:SetProperty(EFFECT_FLAG_PLAYER_TARGET) e:SetTargetRange(0,1) e:SetCondition(function(e) local c=e:GetHandler() local p=Duel.GetCurrentPhase() return Duel.GetAttacker()==c and (p==PHASE_BATTLE_STEP or p==PHASE_DAMAGE or p==PHASE_DAMAGE_CAL)  end) e:SetValue(function(e,re,tp) return re:IsHasType(EFFECT_TYPE_ACTIVATE) and re:GetHandler():IsType(TYPE_SPELL) end) c:RegisterEffect(e) end

do local e=Effect.CreateEffect(c) e:SetType(EFFECT_TYPE_FIELD) e:SetCode(EFFECT_UPDATE_ATTACK) e:SetRange(LOCATION_MZONE) e:SetTargetRange(0,LOCATION_MZONE) e:SetTarget(function(e,tc) return tc==e:GetHandler():GetBattleTarget() and tc:IsAttribute(ATTRIBUTE_LIGHT) and Duel.GetCurrentPhase()==PHASE_DAMAGE_CAL end) e:SetValue(-300) c:RegisterEffect(e) end
end
