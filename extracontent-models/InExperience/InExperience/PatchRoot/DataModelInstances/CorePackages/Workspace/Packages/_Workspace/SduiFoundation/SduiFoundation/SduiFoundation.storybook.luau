local parent = script:FindFirstAncestor("SduiFoundation").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local ReactRoblox = require(parent.Dev.ReactRoblox)

local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device

local v = { Light = ColorMode.Light, Dark = ColorMode.Dark }

return {
	name = "SduiFoundation",
	roact = React,
	reactRoblox = ReactRoblox,
	mapStory = function(p)
		return function(props)
			return React.createElement(FoundationProvider, {
				colorMode = v[props.theme],
				device = Device[props.platform],
				preferences = props.settings,
				scale = props.settings and props.settings.scale
			}, { Child = React.createElement(p, props) })
		end
	end
}
