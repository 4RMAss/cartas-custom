local s,id=GetID()
function s.initial_effect(c)

local e=Fusion.CreateSummonEff(c,function(c) return c:IsSetCard(0x1e90) end) c:RegisterEffect(e)
end
