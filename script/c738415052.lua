-- Bandivolt Caja Checkpoint
local s,id=GetID()
Duel.LoadScript("bandivolt_lib.lua")
function s.initial_effect(c)
	local R=BandivoltLib
	local e=R.act(c,id,CATEGORY_SPECIAL_SUMMON,R.reborntg,R.rebornop(POS_FACEUP_DEFENSE))
	e:SetHintTiming(0,TIMING_END_PHASE)
end
