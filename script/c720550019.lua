local s,id=GetID()
Duel.LoadScript("numen.lua")
function s.initial_effect(c)
 Numen.main(c,19)
end
