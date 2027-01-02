-- Seraph Choir Dragon Angel
Duel.LoadScript("seraph_utility.lua")
local s,id=GetID()
function s.initial_effect(c)
	SC.synchro(c)
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsSetCard,SC.SET),1,99)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_SINGLE)
	e:SetCode(EFFECT_PIERCE)
	c:RegisterEffect(e)
	SC.castigo(c,id,function(e,tp,rc,p)
		local g=Duel.GetFieldGroup(p,LOCATION_HAND,0)
		if #g>0 then Duel.SendtoGrave(g:RandomSelect(tp,1),REASON_EFFECT+REASON_DISCARD) end
	end)
	SC.flush()
end
s.listed_series={SC.SET}
