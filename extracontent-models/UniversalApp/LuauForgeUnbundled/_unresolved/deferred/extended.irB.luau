local CorePackages = game:GetService("CorePackages")

local Roact = require(CorePackages.Packages.Roact)
local React = require(CorePackages.Packages.React)

local getTestId = require("@game/CorePackages/Workspace/Packages/RoactUtils").getTestId
local fFlagLuaAppAddTestIdsForArrow = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppAddTestIdsForArrow

local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local withStyle = UIBlox.Style.withStyle
local module = require("@luauforge/bundled/ezA")

local extended = Roact.PureComponent:extend("EmailVerificationUpsellLink")

extended.defaultProps = { textPadding = 8, shouldUseAutomaticSize = false }

function extended.render(p2)
	local props = p2.props
	local textKey = props.textKey
	local layoutOrder = props.layoutOrder
	local onActivatedCallback = props.onActivatedCallback
	local isPrimaryLink = props.isPrimaryLink
	local textPadding = props.textPadding
	local shouldUseAutomaticSize = props.shouldUseAutomaticSize

	return withStyle(function(data)
		return module({ linkText = textKey })(function(p3)
			local subHeader1 = isPrimaryLink and data.Font.SubHeader1 or data.Font.CaptionBody
			local color = onActivatedCallback and data.Theme.SystemPrimaryDefault.Color
				or data.Theme.UIDefault.Color
			local v5 = subHeader1.RelativeSize * data.Font.BaseSize

			local v6 = if fFlagLuaAppAddTestIdsForArrow and props.testId then getTestId(props.testId) else nil

			local createElement = Roact.createElement
			local v8 = {}
			v8.BackgroundTransparency = 1
			v8.RichText = true
			v8.Text = string.format("<u>%s</u>", p3.linkText)

			local v9 = if shouldUseAutomaticSize then UDim2.new(0, 0, 0, 0) else UDim2.new(1, 0, 0, v5 + textPadding)
			v8.Size = v9

			local v10 = if shouldUseAutomaticSize then Enum.AutomaticSize.XY else nil
			v8.AutomaticSize = v10
			local v12

			if isPrimaryLink then
				v12 = data.Tokens.Typography.TitleLarge.Font
			else
				v12 = data.Tokens.Typography.BodySmall.Font
			end

			v8.FontFace = normalizeFontFace(v12)

			v8.TextColor3 = color
			v8.TextTransparency = data.Theme.TextDefault.Transparency
			v8.TextSize = v5
			v8.LayoutOrder = layoutOrder
			v8[React.Tag] = v6
			v8[Roact.Event.Activated] = onActivatedCallback
			return createElement("TextButton", v8)
		end)
	end)
end

return extended
