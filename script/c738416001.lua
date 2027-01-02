-- Testamentum Dios, el Creador
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	local a=R.eff(c,id,nil,EFFECT_TYPE_ACTIVATE,EVENT_FREE_CHAIN,nil,CATEGORY_TOHAND,nil,nil,nil,function(e,tp)
		if not e:GetHandler():IsRelateToEffect(e) then return end
		if Duel.IsExistingMatchingCard(R.lv4,tp,LOCATION_DECK,0,1,nil) and Duel.SelectYesNo(tp,aux.Stringid(id,1)) then R.thdo(tp,R.lv4,LOCATION_DECK) end
	end)
	a:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH)
	c:RegisterEffect(a)
 local p=Effect.CreateEffect(c)
 p:SetType(EFFECT_TYPE_SINGLE)
 p:SetCode(EFFECT_INDESTRUCTABLE_COUNT)
 p:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
 p:SetRange(LOCATION_FZONE)
 p:SetCountLimit(1)
 p:SetValue(function(e,re,r,rp) return (r&REASON_EFFECT)~=0 and rp~=e:GetHandlerPlayer() end)
 c:RegisterEffect(p)
	local u=R.eff(c,id,nil,EFFECT_TYPE_FIELD,EFFECT_UPDATE_ATTACK,LOCATION_FZONE)
	u:SetTargetRange(LOCATION_MZONE,0)
	u:SetTarget(function(e,tc) return R.xyz(tc) end)
	u:SetValue(200)
	c:RegisterEffect(u)
	local rep=R.eff(c,id,nil,EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS,EFFECT_DESTROY_REPLACE,LOCATION_FZONE)
	local function repf(tc,tp) return R.xyz(tc) and tc:IsControler(tp) and tc:IsLocation(LOCATION_MZONE) and tc:IsReason(REASON_EFFECT) and not tc:IsReason(REASON_REPLACE) and tc:CheckRemoveOverlayCard(tp,1,REASON_EFFECT) end
	rep:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return eg:IsExists(repf,1,nil,tp) end
		if Duel.SelectEffectYesNo(tp,e:GetHandler(),96) then
			local g=eg:Filter(repf,nil,tp)
			for tc in g:Iter() do tc:RemoveOverlayCard(tp,1,1,REASON_EFFECT) end
			g:KeepAlive()
			e:SetLabelObject(g)
			return true
		end
		return false
	end)
	rep:SetValue(function(e,tc) local g=e:GetLabelObject() return g and g:IsContains(tc) end)
	c:RegisterEffect(rep)
end
s.listed_series={0x7b2}
