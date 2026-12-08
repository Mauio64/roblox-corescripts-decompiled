local module = require("@luauforge/bundled/dYx")
local UIBlox = require("@game/CorePackages/Workspace/Packages/UIBlox")
local LuaSocialLibrariesDeps = require("@game/CorePackages/Workspace/Packages/LuaSocialLibrariesDeps")
local normalizeFontFace = require("@game/CorePackages/Workspace/Packages/Foundation").Utility.normalizeFontFace

local fitTextLabel = LuaSocialLibrariesDeps.RoactFitComponents.FitTextLabel
local withStyle = UIBlox.Style.withStyle

return function(data)
	local contentWidth = data.contentWidth
	local layoutOrder = data.layoutOrder
	local errorText = data.errorText

	return withStyle(function(props)
		return module.createElement(fitTextLabel, {
			BackgroundTransparency = 1,
			width = fitTextLabel.Width.FitToText,
			maximumWidth = contentWidth,
			Font = normalizeFontFace(props.Tokens.Typography.CaptionSmall.Font),
			LayoutOrder = layoutOrder or nil,
			Text = errorText,
			TextColor3 = props.Theme.Alert.Color,
			TextSize = props.Font.BaseSize * props.Font.Footer.RelativeSize,
			TextTransparency = props.Theme.TextDefault.Transparency,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Center,
			AnchorPoint = Vector2.new(0, 0)
		})
	end)
end
