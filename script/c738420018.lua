-- Lía, Archimaga Estelar
Duel.LoadScript("grimorio_util.lua")
local s,id=GetID()
local G=Grimorio
function s.initial_effect(c)
	G.FinalForm(c)
	G.Inherit(c)
end
