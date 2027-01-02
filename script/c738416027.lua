-- Testamentum Pablo, el Converso
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	R.onsum(c,id,0,0,CATEGORY_ATKCHANGE,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(Card.IsFaceup,tp,0,LOCATION_MZONE,1,nil) end
	end,function(e,tp)
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
		local tc=Duel.SelectMatchingCard(tp,Card.IsFaceup,tp,0,LOCATION_MZONE,1,1,nil):GetFirst()
		if tc then R.temp(e:GetHandler(),tc,EFFECT_UPDATE_ATTACK,-700) end
	end,true)
	local d=R.mat(c,EVENT_BATTLE_DESTROYING,nil,EFFECT_TYPE_XMATERIAL+EFFECT_TYPE_TRIGGER_O)
	d:SetDescription(aux.Stringid(id,1))
	d:SetCategory(CATEGORY_DRAW)
	d:SetCountLimit(1,{id,1})
	d:SetCondition(aux.bdocon)
	d:SetTarget(function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return Duel.IsPlayerCanDraw(tp,1) end
		Duel.SetOperationInfo(0,CATEGORY_DRAW,nil,0,tp,1)
	end)
	d:SetOperation(function(e,tp) Duel.Draw(tp,1,REASON_EFFECT) end)
end
s.listed_series={0x7b2}
