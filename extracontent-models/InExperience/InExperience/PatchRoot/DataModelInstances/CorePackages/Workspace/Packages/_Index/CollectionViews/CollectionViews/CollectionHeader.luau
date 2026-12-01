local CollectionViews = script:FindFirstAncestor("CollectionViews")
local parent = CollectionViews.Parent

local React = require(parent.React)
local Cryo = require(parent.Cryo)
local UIBlox = require(parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local Style = require(parent.Style)
local useDesignTokens = Style.useDesignTokens
local Foundation = require(parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Foundation2 = require(parent.Foundation)
local normalizeFontFace = Foundation2.Utility.normalizeFontFace
local AppBlox = require(parent.AppBlox)
local IconWithTooltip = AppBlox.IconWithTooltip
local Responsive = require(parent.Responsive)
local usePreferredInput = Responsive.usePreferredInput
local checkAndFormatPossibleLink = require(CollectionViews.checkAndFormatPossibleLink)
require(CollectionViews.SeeAllButtonType_Legacy)
local CollectionHeaderMenu = require(CollectionViews.CollectionHeaderMenu)

local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppSortHeaderAnchorTag = SharedFlags.FFlagLuaAppSortHeaderAnchorTag
local FFlagSduiComponentsUseFoundationTokens = SharedFlags.FFlagSduiComponentsUseFoundationTokens

local FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint = SharedFlags.FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint

local iconsactionstruncationCollapse_small = Images["icons/actions/truncationCollapse_small"]
local iconsactionscycleRight = Images["icons/actions/cycleRight"]

local v = {
	AutomaticSize = Enum.AutomaticSize.Y,
	Size = UDim2.new(1, 0, 0, 0),
	tooltipSupportsVR = true,
	tooltipSupportsTenFootUi = true
}

local function HeaderButton(props)
	local v2

	if FFlagSduiComponentsUseFoundationTokens then
		v2 = useTokens()
	else
		v2 = useDesignTokens()
	end

	local size_400 = v2.Size.Size_400
	local emphasis = v2.Color.Content.Emphasis
	local image = props.image
	return React.createElement(ImageSetLabel, {
		Size = props.Size or UDim2.new(0, size_400, 0, size_400),
		BackgroundTransparency = 1,
		Image = image,
		ImageColor3 = emphasis.Color3,
		ImageTransparency = emphasis.Transparency,
		LayoutOrder = props.LayoutOrder,
		Rotation = props.Rotation,
		AnchorPoint = props.AnchorPoint,
		Position = props.Position
	})
end

local function CollectionHeader(p)
	local joined = Cryo.Dictionary.join(v, p)

	local v2, v3 = React.useBinding(0)
	local v4 = React.useCallback(function(p2)
		v3(p2.AbsoluteSize.X)
	end, {})

	local v5 = usePreferredInput()
	local v6

	if FFlagSduiComponentsUseFoundationTokens then
		v6 = useTokens()
	else
		v6 = useDesignTokens()
	end

	local titleTypography = joined.titleTypography or v6.Typography.HeadingSmall
	local titleColor = joined.titleColor or v6.Color.Content.Emphasis

	local subtitleTypography = joined.subtitleTypography or v6.Typography.BodySmall

	local fontSize = joined.subtitleTypography and joined.subtitleTypography.FontSize or 17.64 * v6.Stroke.Standard
	local subtitleColor = joined.subtitleColor or v6.Color.Content.Default

	local size_50 = v6.Size.Size_50

	local size_300 = v6.Size.Size_300

	local v7 = not joined.hideButton and v5 ~= Responsive.Input.Directional and joined.onActivate and true or false

	local size_700 = v6.Size.Size_700

	local size_100 = v6.Size.Size_100

	local size_500 = v6.Size.Size_500

	local v8 = joined.tooltipInfoText ~= nil
	local v9 = not v7 and 0 or size_500
	local v10 = not v8 and 0 or size_700 + size_300
	local v11 = not v8 and 0 or v10
	local v12

	if joined.subtitle == nil then
		v12 = false
	else
		v12 = joined.subtitle ~= ""
	end

	local v13, text = checkAndFormatPossibleLink(joined.subtitle)
	local v14

	if joined.onActivateSubtitle then
		v14 = joined.onActivateSubtitle
	else
		v14 = joined.onActivate
	end

	local richText = joined.onActivateSubtitle and true or v13

	local v15 = richText and not (joined.hideSubtitleChevron or v7)
	local size_250 = v6.Size.Size_250
	local v16 = not v15 and 0 or size_250
	local v17 = richText and v14 ~= nil
	local menuItems, size_1000, v18

	if FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
		if joined.menuItems and #joined.menuItems > 0 then
			menuItems = joined.menuItems
		end

		size_1000 = v6.Size.Size_1000

		if menuItems then
			v18 = size_1000 + size_300
		else
			v18 = 0
		end
	else
		v18 = nil
	end

	local createElement = React.createElement
	local v19 = {
		["Position"] = nil,
		["Position"] = nil,
		Position = joined.Position,
		AutomaticSize = joined.AutomaticSize,
		Size = joined.Size,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = joined.LayoutOrder,
		ZIndex = joined.ZIndex
	}
	local tag = React.Tag
	local v20

	if FFlagLuaAppSortHeaderAnchorTag then
		v20 = joined.headerTag
	end

	v19[tag] = v20
	v19[React.Change.AbsoluteSize] = v4

	local createElement2 = React.createElement
	local v21 = {}
	v21.Text = v7 and "" or nil
	local v22

	if FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
		v22 = -v11 - v18
	else
		v22 = -v11
	end

	v21.Size = UDim2.new(1, v22, 0, 0)

	v21.AutomaticSize = Enum.AutomaticSize.Y
	v21.BackgroundTransparency = 1
	v21.AnchorPoint = joined.AnchorPoint
	v21.BorderSizePixel = 0
	v21.AutoButtonColor = not v7 and nil
	local activated = React.Event.Activated
	local v23

	if v7 then
		v23 = joined.onActivate
	end

	v21[activated] = v23
	v21.Active = v7
	v21.Selectable = v7
	local v25 = {
		UIListLayout = React.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Vertical,
			Padding = UDim.new(0, size_50),
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Center
		}),
		TitleContainer = 0,
		SubtitleFrame = 0
	}

	local createElement3 = React.createElement
	local v26 = {
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 0),
		LayoutOrder = 1,
		BackgroundTransparency = 1,
		BorderSizePixel = 0
	}

	local v27 = {
		UIListLayout = React.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, size_100),
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Center
		}),
		Title = 0,
		SeeAllButton = 0
	}
	local title

	if typeof(joined.title) == "string" then
		title = React.createElement("TextLabel", {
			BackgroundTransparency = 1,
			Text = joined.title,
			AutomaticSize = Enum.AutomaticSize.XY,
			Size = UDim2.new(0, 0, 0, 0),
			FontFace = normalizeFontFace(titleTypography.Font),
			TextSize = titleTypography.FontSize,
			TextTransparency = titleColor.Transparency,
			TextColor3 = titleColor.Color3,
			TextWrapped = false,
			TextTruncate = Enum.TextTruncate.SplitWord,
			TextXAlignment = Enum.TextXAlignment.Left,
			LayoutOrder = 1
		}, {
			UISizeConstraint = React.createElement("UISizeConstraint", {
				MaxSize = v2:map(function(p2: number)
					local v24

					if FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
						v24 = p2 - v9 - v10 - v18
					else
						v24 = p2 - v9 - v10
					end

					if v24 > 0 then
						return Vector2.new(v24, 1e999)
					end

					return nil
				end)
			})
		})
	elseif typeof(joined.title) == "function" then
		title = joined.title()
	end

	v27.Title = title

	v27.SeeAllButton = v7
		and React.createElement(HeaderButton, {
			LayoutOrder = 2,
			Size = UDim2.fromOffset(size_500, size_500),
			image = iconsactionscycleRight
		})
		or nil
	v25.TitleContainer = createElement3("Frame", v26, v27)
	local subtitleFrame

	if v12 then
		local createElement4 = React.createElement
		local v24 = {}
		v24.LayoutOrder = 2
		v24.Text = v17 and "" or nil
		v24.Size = UDim2.new(1, 0, 0, 0)
		v24.AutomaticSize = Enum.AutomaticSize.Y
		v24.BackgroundTransparency = 1
		v24.BorderSizePixel = 0
		v24.AutoButtonColor = not v17 and nil
		local activated2 = React.Event.Activated

		if not v17 then
			v14 = nil
		end

		v24[activated2] = v14
		v24.Active = v17
		v24.Selectable = v17
		subtitleFrame = createElement4(v17 and "TextButton" or "Frame", v24, {
			UIListLayout = React.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				FillDirection = Enum.FillDirection.Horizontal,
				Padding = UDim.new(0, v6.Size.Size_50),
				HorizontalAlignment = Enum.HorizontalAlignment.Left,
				VerticalAlignment = Enum.VerticalAlignment.Center
			}),
			Subtitle = React.createElement("TextLabel", {
				LayoutOrder = 1,
				BackgroundTransparency = 1,
				Text = text,
				AutomaticSize = Enum.AutomaticSize.XY,
				Size = UDim2.new(0, 0, 0, 0),
				FontFace = normalizeFontFace(subtitleTypography.Font),
				TextSize = fontSize,
				TextTransparency = titleColor.Transparency,
				TextColor3 = subtitleColor.Color3,
				TextWrapped = false,
				TextTruncate = Enum.TextTruncate.SplitWord,
				TextXAlignment = Enum.TextXAlignment.Left,
				RichText = richText
			}, {
				UISizeConstraint = React.createElement("UISizeConstraint", {
					MaxSize = v2:map(function(p2: number)
						local v28

						if FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
							v28 = p2 - v16 - v18
						else
							v28 = p2 - v16
						end

						if v28 > 0 then
							return Vector2.new(v28, 1e999)
						end

						return nil
					end)
				})
			}),
			SubtitleLinkArrow = v15 and React.createElement(
				"Frame",
				{
					LayoutOrder = 2,
					Size = UDim2.fromOffset(v16, v16),
					BackgroundTransparency = 1,
					ClipsDescendants = true
				},
				{
					Icon = React.createElement(HeaderButton, {
						image = iconsactionstruncationCollapse_small,
						Size = UDim2.new(1, v6.Size.Size_50, 1, v6.Size.Size_50),
						Rotation = 90,
						Position = UDim2.fromScale(0.5, 0.5),
						AnchorPoint = Vector2.new(0.5, 0.5)
					})
				}
			) or nil
		}) or nil
	end

	v25.SubtitleFrame = subtitleFrame
	local v24 = {
		LeftContentFrame = createElement2(v7 and "TextButton" or "Frame", v21, v25),
		IconWithTooltip = 0,
		HeaderMenu = 0
	}
	local iconWithTooltip

	if v8 then
		local createElement4 = React.createElement
		local v28 = {
			tooltipOrientation = TooltipOrientation.Bottom,
			hoverText = joined.tooltipInfoText,
			triggerPointName = "IconWithTooltip",
			onActivateTooltip = joined.onActivateInfoIcon,
			supportVR = joined.tooltipSupportsVR,
			supportTenFootUi = joined.tooltipSupportsTenFootUi,
			size = UDim2.new(0, size_700, 0, size_700),
			position = 0,
			anchorPoint = 0
		}
		local position

		if v12 then
			position = UDim2.new(1, not FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint and 0 or -v18, 0, 0)
		else
			position = UDim2.new(
				1,
				not FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint and 0 or -v18,
				0.5,
				0
			)
		end

		v28.position = position
		local anchorPoint

		if v12 then
			anchorPoint = Vector2.new(1, 0)
		else
			anchorPoint = Vector2.new(1, 0.5)
		end

		v28.anchorPoint = anchorPoint
		iconWithTooltip = createElement4(IconWithTooltip, v28) or nil
	end

	v24.IconWithTooltip = iconWithTooltip
	local headerMenu

	if FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint and menuItems then
		local createElement4 = React.createElement
		local v28 = {
			Size = UDim2.fromOffset(size_1000, 0),
			BackgroundTransparency = 1,
			Position = 0,
			AnchorPoint = 0
		}
		local position

		if v12 then
			position = UDim2.fromScale(1, 0)
		else
			position = UDim2.fromScale(1, 0.5)
		end

		v28.Position = position
		local anchorPoint

		if v12 then
			anchorPoint = Vector2.new(1, 0)
		else
			anchorPoint = Vector2.new(1, 0.5)
		end

		v28.AnchorPoint = anchorPoint

		local createElement5 = React.createElement
		local anchorPoint2

		if v12 then
			anchorPoint2 = Vector2.zero
		else
			anchorPoint2 = Vector2.new(0, 0.5)
		end

		headerMenu = createElement4("Frame", v28, {
			Menu = createElement5(CollectionHeaderMenu, {
				menuItems = menuItems,
				anchorPoint = anchorPoint2
			})
		})
	end

	v24.HeaderMenu = headerMenu
	return createElement("Frame", v19, v24)
end

return React.memo(CollectionHeader)
