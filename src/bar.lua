--[[pod_format="raw",created="2026-12-28 22:03:30",modified="2026-12-29 17:48:04",revision=24]]
--[[
Program : CalCauldron
File : bar.lua
Author : Skalefou
Description : GUI Scientific Calculator
File Description : Manages the calculation and result bar,
including its GUI appearance and behavior

Note : Code written by hand
--]]

local bar = nil

local allowed_chars = {
	["+"] = true,
	["-"] = true,
	["*"] = true,
	["/"] = true,
	["%"] = true,
	["^"] = true,
	["."] = true,
	[","] = true,
	["("] = true,
	[")"] = true
}

--[[
Configure the bar
	- Create the bar and attach it to the GUI
	- Apply a filter to allow only numbers, arithmetic operators, decimal separators, parenthesis
--]]
function create_bar(gui)
	bar = gui:attach_text_editor{
		x 				= 5,
		y 				= 5,
		width 		= 150,
		height 		= 15,
		max_lines 	= 1
	}
	set_focus_bar()
		
	bar.text_callback = function(self, txt)
		if (tonum(txt) or allowed_chars[txt]) return true
	end
end

--[[
Returns keyboard focus to the bar
--]]
function set_focus_bar()
	bar:set_keyboard_focus(true)
end