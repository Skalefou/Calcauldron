--[[pod_format="raw",created="2026-12-28 21:21:02",modified="2026-12-29 17:51:56",revision=26]]
--[[
Program : CalCauldron
File : main.lua
Author : Skalefou
Description : GUI Scientific Calculator
File Description : Manages the general behavior of the program
Note : Code written by hand
--]]

include "bar.lua"


--	Create the window and the GUI
function _init()
	window{
	width 		= 160,
	height 		= 135,
	resizeable 	= false,
	title 			= "Calcauldron"
	}
	
	gui = create_gui()
	
	create_bar(gui)
	gui.click = set_focus_bar
end

function _draw()
	cls(7)
	gui:draw_all()
end

function _update()
	gui:update_all()
end