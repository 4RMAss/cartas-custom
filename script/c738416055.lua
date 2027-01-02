-- Testamentum Los Cuatro Jinetes
local s,id=GetID()
Duel.LoadScript("testamentum_lib.lua")
function s.initial_effect(c)
	local R=TestaLib
	Xyz.AddProcedure(c,aux.FilterBoolFunctionEx(Card.IsSetCard,R.SET),8,3,function(tc) return R.xyz(tc) and tc:IsRank(6) end,aux.Stringid(id,0))
	c:EnableReviveLimit()
	local a=R.eff(c,id,1,EFFECT_TYPE_IGNITION,nil,LOCATION_MZONE,CATEGORY_DESTROY,nil,R.detach(1),function(e,tp,eg,ep,ev,re,r,rp,chk)
		local b1=Duel.IsExistingMatchingCard(Card.IsSpellTrap,tp,0,LOCATION_ONFIELD,1,nil)
		local b2=Duel.IsExistingMatchingCard(Card.IsDefensePos,tp,0,LOCATION_MZONE,1,nil)
		if chk==0 then return b1 or b2 end
		local op
		if b1 and b2 then op=Duel.SelectOption(tp,aux.Stringid(id,2),aux.Stringid(id,3)) elseif b1 then op=0 else op=1 end
		e:SetLabel(op)
	end,function(e,tp)
		local g
		if e:GetLabel()==0 then g=Duel.GetMatchingGroup(Card.IsSpellTrap,tp,0,LOCATION_ONFIELD,nil)
		else g=Duel.GetMatchingGroup(Card.IsDefensePos,tp,0,LOCATION_MZONE,nil) end
		Duel.Destroy(g,REASON_EFFECT)
	end)
	a:SetCountLimit(1,id)
	c:RegisterEffect(a)
	c:RegisterEffect(R.eff(c,id,4,EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_F,EVENT_BATTLE_DESTROYING,nil,CATEGORY_DAMAGE,aux.bdocon,nil,function(e,tp,eg,ep,ev,re,r,rp,chk)
		if chk==0 then return true end
		Duel.SetOperationInfo(0,CATEGORY_DAMAGE,nil,0,1-tp,500)
	end,function(e,tp) Duel.Damage(1-tp,500,REASON_EFFECT) end))
end
s.listed_series={0x7b2}
