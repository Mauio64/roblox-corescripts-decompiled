local ModelViewport = script:FindFirstAncestor("ModelViewport")

local parent = ModelViewport.Parent
local React = require(parent.React)
local Foundation = require(parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local Theme = Foundation.Enums.Theme
local Device = Foundation.Enums.Device
local ReactRoblox = require(parent.Dev.ReactRoblox)

local v = { Light = Theme.Light, Dark = Theme.Dark }

local v2 = { Console = Device.Console, Desktop = Device.Desktop }

local styleTable = {
	Default = { themeName = "Dark", fontName = "Gotham" },
	Light = { themeName = "Light", fontName = "Gotham" },
	Dark = { themeName = "Dark", fontName = "Gotham" }
}

return {
	name = "ModelViewport",
	storyRoot = ModelViewport,
	roact = React,
	reactRoblox = ReactRoblox,
	mapStory = function(p)
		return function(p2)
			local theme = v[p2.theme]

			return React.createElement(
				"Frame",
				{
					AutomaticSize = Enum.AutomaticSize.Y,
					Size = UDim2.fromScale(1, 0),
					BackgroundTransparency = 1
				},
				{
					UIPadding = React.createElement("UIPadding", {
						PaddingTop = UDim.new(0, 10),
						PaddingBottom = UDim.new(0, 10),
						PaddingLeft = UDim.new(0, 10),
						PaddingRight = UDim.new(0, 10)
					}),
					FoundationProvider = React.createElement(
						FoundationProvider,
						{
							styleTable = styleTable,
							theme = theme,
							device = v2[p2.platform],
							DONOTUSE_colorUpdate = true
						},
						{ Child = React.createElement(p, p2) }
					)
				}
			)
		end
	end
}
