local s,id=GetID()
Duel.LoadScript("numen.lua")
function s.initial_effect(c)
 Numen.spell(c,23)
end
