-- Seraph Choir Acolyte
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	local function f(c) return SC.fmon(c) and c:HasLevel() end
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetType(EFFECT_TYPE_IGNITION)
	e:SetProperty(EFFECT_FLAG_CARD_TARGET)
	e:SetRange(LOCATION_MZONE)
	e:SetCountLimit(1)
	e:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(tp) and f(chkc) and chkc~=e:GetHandler() end
		if chk==0 then return Duel.IsExistingTarget(f,tp,LOCATION_MZONE,0,1,e:GetHandler()) end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
		Duel.SelectTarget(tp,f,tp,LOCATION_MZONE,0,1,1,e:GetHandler())
	end)
	e:SetOperation(function(e,tp)
		local tc=Duel.GetFirstTarget()
		if tc:IsRelateToEffect(e) and tc:IsFaceup() then
			SC.give(e:GetHandler(),tc,EFFECT_UPDATE_LEVEL,Duel.AnnounceNumber(tp,1,2),RESET_PHASE+PHASE_END)
		end
	end)
	c:RegisterEffect(e)
	SC.flush()
end
s.listed_series={SC.SET}
