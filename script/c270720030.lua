local s,id=GetID()
function s.initial_effect(c)
local e=Fusion.CreateSummonEff(c,{fusfilter=function(c) return c:IsSetCard(0x1e90) end,matfilter=function(c) return c:IsLocation(LOCATION_MZONE) end,extrafil=function(e,tp,mg) return Duel.GetMatchingGroup(function(c) return c:IsMonster() and c:IsAbleToRemove() end,tp,LOCATION_GRAVE,0,nil) end,extraop=function(e,tc,tp,sg) local g=sg:Filter(Card.IsLocation,nil,LOCATION_GRAVE) if #g>0 then Duel.Remove(g,POS_FACEUP,REASON_EFFECT+REASON_MATERIAL+REASON_FUSION) sg:Sub(g) end end,stage2=s.stage2}) c:RegisterEffect(e)
end
function s.stage2(e,tc,tp,sg,chk)
if chk~=1 then return end
local x=Effect.CreateEffect(e:GetHandler()) x:SetType(EFFECT_TYPE_SINGLE) x:SetCode(EFFECT_UPDATE_ATTACK) x:SetValue(1000) x:SetReset(RESET_EVENT+RESETS_STANDARD) tc:RegisterEffect(x)
for _,code in ipairs({EFFECT_INDESTRUCTABLE_BATTLE,EFFECT_INDESTRUCTABLE_EFFECT}) do local x=Effect.CreateEffect(e:GetHandler()) x:SetType(EFFECT_TYPE_SINGLE) x:SetCode(code) x:SetValue(code==EFFECT_INDESTRUCTABLE_BATTLE and 1 or function(e,re,rp) return rp==1-tp end) x:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END) tc:RegisterEffect(x) end
end
