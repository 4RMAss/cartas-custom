-- Seraph Choir Cathedral
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.act(c,nil,nil,nil,function(e,tp)
		local f=aux.AND(function(c) return SC.mon(c) and c:IsLevelBelow(4) end,Card.IsAbleToHand)
		if e:GetHandler():IsRelateToEffect(e) and SC.has(tp,f,LOCATION_DECK,nil) and Duel.SelectYesNo(tp,aux.Stringid(id,0)) then SC.search(tp,function(c) return SC.mon(c) and c:IsLevelBelow(4) end,LOCATION_DECK) end
	end)
	local tg=function(e,c) return c:IsSetCard(SC.SET) end
	SC.field(c,LOCATION_FZONE,EFFECT_UPDATE_ATTACK,LOCATION_MZONE,0,tg,200)
	SC.field(c,LOCATION_FZONE,EFFECT_UPDATE_DEFENSE,LOCATION_MZONE,0,tg,200)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e:SetCode(EVENT_SPSUMMON_SUCCESS)
	e:SetRange(LOCATION_FZONE)
	e:SetOperation(function(e,tp,eg)
		if eg:IsExists(function(c) return SC.fmon(c) and c:IsSummonType(SUMMON_TYPE_SYNCHRO) and c:IsSummonPlayer(tp) end,1,nil) then
			Duel.Recover(tp,300,REASON_EFFECT)
		end
	end)
	c:RegisterEffect(e)
	SC.flush()
end
s.listed_series={SC.SET}
