local parent = script.Parent
local parent2 = parent.Parent

local React = require(parent2.React)
local CoreGuiCommon = require(parent2.CoreGuiCommon)
local HelpPageContainer = require(parent.Components.HelpPageContainer)
local KeybindContextProvider = require(parent.Context.KeybindContextProvider)
local FFlagHelpPageGamepadScroll = require(parent.Flags.FFlagHelpPageGamepadScroll)
local useGamepadStickScroll = CoreGuiCommon.Hooks.useGamepadStickScroll

local function _createPageView(p)
	if FFlagHelpPageGamepadScroll then
		useGamepadStickScroll({
			actionName = "RbxHelpPageGamepadStickScroll",
			scrollingFrameRef = React.useRef(p.scrollingFrame),
			enabled = true
		})
	end

	return React.createElement(KeybindContextProvider, nil, {
		HelpPageContainer = React.createElement(HelpPageContainer)
	})
end

return _createPageView
