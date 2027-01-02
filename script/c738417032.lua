-- Escudo de Red Synaptron
local s,id=GetID()
Duel.LoadScript("synaptron_lib.lua")
function s.initial_effect(c)
	local R=SynLib
	R.synchro(c)
	local t=R.eff(c,id,nil,EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS,EFFECT_DESTROY_REPLACE,LOCATION_MZONE)
    t:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
        local f=function(tc) return tc~=e:GetHandler() and tc:IsControler(tp) and R.fmon(tc) and tc:IsReason(REASON_EFFECT) and tc:GetReasonPlayer()==1-tp and not tc:IsReason(REASON_REPLACE) end
        if chk==0 then return eg:IsExists(f,1,nil) end
        if not Duel.SelectEffectYesNo(tp,e:GetHandler(),96) then return false end
        Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
        local g=eg:FilterSelect(tp,f,1,1,nil)
        e:SetLabelObject(g:GetFirst())
        return #g>0
    end)
    t:SetValue(function(e,tc) return tc==e:GetLabelObject() end)
    t:SetCountLimit(1)
	c:RegisterEffect(t)
	local p=R.eff(c,id,nil,EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS,EFFECT_DESTROY_REPLACE,LOCATION_MZONE,nil,nil,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		local h=e:GetHandler()
		if chk==0 then return h:IsReason(REASON_BATTLE+REASON_EFFECT) and not h:IsReason(REASON_REPLACE) and Duel.IsCanRemoveCounter(tp,1,0,R.CT,1,REASON_EFFECT) end
		return Duel.SelectEffectYesNo(tp,h,96)
	end,function(e,tp) Duel.RemoveCounter(tp,1,0,R.CT,1,REASON_EFFECT) end,EFFECT_FLAG_SINGLE_RANGE)
	c:RegisterEffect(p)
end
s.listed_series={0x7c3}
