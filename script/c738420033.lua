-- Lía, Maga del Tiempo
Duel.LoadScript("grimorio_util.lua")
local s,id=GetID()
local G=Grimorio
function s.initial_effect(c)
	G.BasicForm(c,G.C(30))
end
