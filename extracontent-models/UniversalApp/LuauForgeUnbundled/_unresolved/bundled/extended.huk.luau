local CorePackages = game:GetService("CorePackages")

local Roact = require(CorePackages.Packages.Roact)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local AvatarExperienceDeps = require(CorePackages.Packages.AvatarExperienceDeps)

local roactFitComponents = AvatarExperienceDeps.RoactFitComponents
local fitFrameVertical = roactFitComponents.FitFrameVertical
local RoactGamepad = require(CorePackages.Packages.RoactGamepad)
local t = require(CorePackages.Packages.t)

local withStyle = UIBlox.Style.withStyle

local withLocalization = require("@game/CorePackages/Workspace/Packages/Localization").withLocalization

local fFlagAXEnableInventorySearch = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXEnableInventorySearch

local extended = Roact.PureComponent:extend("EmptyPage")

local quad = roactFitComponents.Rect.quad(9, 0, 24, 0)
extended.validateProps = t.strictInterface({
	page = t.table,
	searchQuery = t.optional(t.string),
	NextSelectionUp = t.optional(t.table),
	NextSelectionDown = t.optional(t.table)
})

function extended.render(p2)
	local page = p2.props.page
	local emptyString = page.EmptyString or page.Title
	local searchQuery = if fFlagAXEnableInventorySearch then p2.props.searchQuery else nil

	return withStyle(function(data)
		return withLocalization({
			itemType = emptyString,
			noItemsLabel = "Feature.Avatar.Label.NoItems",
			noSearchResultsLabel = fFlagAXEnableInventorySearch and searchQuery and {
				"Feature.Avatar.Label.NoInventorySearchResults",
				query = searchQuery
			} or nil
		})(function(props)
			local v5 = props.noItemsLabel:gsub("({itemType})", props.itemType)

			if fFlagAXEnableInventorySearch and searchQuery then
				v5 = props.noSearchResultsLabel
			end

			local theme = data.Theme
			local font = data.Font
			local v6 = font.BaseSize * font.Header2.RelativeSize
			local v7 = RoactGamepad.Focusable[fitFrameVertical]
			local createElement = Roact.createElement
			local v8 = {
				width = UDim.new(1, 0),
				contentPadding = UDim.new(0, 22),
				margin = quad,
				FillDirection = Enum.FillDirection.Vertical,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				BorderSizePixel = 0,
				BackgroundColor3 = theme.BackgroundDefault.Color,
				BackgroundTransparency = theme.BackgroundDefault.Transparency,
				NextSelectionUp = p2.props.NextSelectionUp,
				NextSelectionDown = p2.props.NextSelectionDown
			}

			local createElement2 = Roact.createElement
			local v11 = {
				Size = UDim2.new(1, 0, 0, v6),
				BackgroundTransparency = 1,
				Text = v5,
				TextSize = v6,
				TextColor3 = theme.TextDefault.Color,
				TextTransparency = theme.TextDefault.TextTransparency,
				TextXAlignment = Enum.TextXAlignment.Center,
				TextTruncate = 0,
				LayoutOrder = 1,
				FontFace = 0
			}
			local v12 = if searchQuery then Enum.TextTruncate.AtEnd else nil
			v11.TextTruncate = v12

			v11.FontFace = normalizeFontFace(data.Tokens.Typography.TitleLarge.Font)
			return createElement(v7, v8, {
				NoItemsText = createElement2("TextLabel", v11)
			})
		end)
	end)
end

return extended
