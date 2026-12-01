local React = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/React")
local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/Cryo")
local UIBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/UIBlox")
local images = UIBlox.App.ImageSet.Images
local imageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local tooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local useDesignTokens = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/Style").useDesignTokens
local useTokens = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/Foundation").Hooks.useTokens
local normalizeFontFace = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/Foundation").Utility.normalizeFontFace
local iconWithTooltip = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/AppBlox").IconWithTooltip
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/Responsive")
local usePreferredInput = Responsive.usePreferredInput
local checkAndFormatPossibleLink = require("@game/CorePackages/Workspace/Packages/_Index/CollectionViews/CollectionViews/checkAndFormatPossibleLink")
require("@game/CorePackages/Workspace/Packages/_Index/CollectionViews/CollectionViews/SeeAllButtonType_Legacy")
local CollectionHeaderMenu = require("@game/CorePackages/Workspace/Packages/_Index/CollectionViews/CollectionViews/CollectionHeaderMenu")

local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/SharedFlags")
local fFlagLuaAppSortHeaderAnchorTag = SharedFlags.FFlagLuaAppSortHeaderAnchorTag
local fFlagSduiComponentsUseFoundationTokens = SharedFlags.FFlagSduiComponentsUseFoundationTokens

local fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint = SharedFlags.FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint

local iconsactionstruncationCollapse_small = images["icons/actions/truncationCollapse_small"]
local iconsactionscycleRight = images["icons/actions/cycleRight"]

local v5 = {
	AutomaticSize = Enum.AutomaticSize.Y,
	Size = UDim2.new(1, 0, 0, 0),
	tooltipSupportsVR = true,
	tooltipSupportsTenFootUi = true
}

local function HeaderButton(props)
	local v6 = if fFlagSduiComponentsUseFoundationTokens then useTokens() else useDesignTokens()
	local size_400 = v6.Size.Size_400
	local emphasis = v6.Color.Content.Emphasis
	local image = props.image
	return React.createElement(imageSetLabel, {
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

local function CollectionHeader(p2)
	local joined = Cryo.Dictionary.join(v5, p2)

	local v6, v7 = React.useBinding(0)
	local v8 = React.useCallback(function(p3)
		v7(p3.AbsoluteSize.X)
	end, {})

	local v9 = usePreferredInput()

	local v10 = if fFlagSduiComponentsUseFoundationTokens then useTokens() else useDesignTokens()
	local titleTypography = joined.titleTypography or v10.Typography.HeadingSmall
	local titleColor = joined.titleColor or v10.Color.Content.Emphasis

	local subtitleTypography = joined.subtitleTypography or v10.Typography.BodySmall

	local fontSize = joined.subtitleTypography and joined.subtitleTypography.FontSize
		or 17.64 * v10.Stroke.Standard
	local subtitleColor = joined.subtitleColor or v10.Color.Content.Default

	local size_50 = v10.Size.Size_50

	local size_300 = v10.Size.Size_300

	local v11 = not joined.hideButton and v9 ~= Responsive.Input.Directional and joined.onActivate and true
		or false

	local size_700 = v10.Size.Size_700

	local size_100 = v10.Size.Size_100

	local size_500 = v10.Size.Size_500

	local v12 = joined.tooltipInfoText ~= nil
	local v13 = not v11 and 0 or size_500
	local v14 = not v12 and 0 or size_700 + size_300
	local v15 = not v12 and 0 or v14
	local v16 = not (joined.subtitle == nil) and joined.subtitle ~= ""
	local v17, v18 = checkAndFormatPossibleLink(joined.subtitle)

	local v19 = if joined.onActivateSubtitle then joined.onActivateSubtitle else joined.onActivate
	local v20 = joined.onActivateSubtitle and true or v17

	local v21 = v20 and not (joined.hideSubtitleChevron or v11)
	local size_250 = v10.Size.Size_250
	local v22 = not v21 and 0 or size_250
	local v23 = v20 and v19 ~= nil
	local menuItems, size_1000, v24

	if fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
		if joined.menuItems and #joined.menuItems > 0 then
			menuItems = joined.menuItems
		end

		size_1000 = v10.Size.Size_1000
		v24 = if menuItems then size_1000 + size_300 else 0
	else
		v24 = nil
	end

	local createElement = React.createElement
	local v26 = {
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
	local v27 = if fFlagLuaAppSortHeaderAnchorTag then joined.headerTag else nil
	v26[tag] = v27
	v26[React.Change.AbsoluteSize] = v8

	local createElement2 = React.createElement
	local v30 = {}
	v30.Text = v11 and "" or nil
	local newUDim2 = UDim2.new

	local v32 = if fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then -v15 - v24 else -v15
	v30.Size = newUDim2(1, v32, 0, 0)

	v30.AutomaticSize = Enum.AutomaticSize.Y
	v30.BackgroundTransparency = 1
	v30.AnchorPoint = joined.AnchorPoint
	v30.BorderSizePixel = 0
	v30.AutoButtonColor = if v11 then false else nil
	local activated = React.Event.Activated
	local v34 = if v11 then joined.onActivate else nil
	v30[activated] = v34
	v30.Active = v11
	v30.Selectable = v11
	local v35 = {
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
	local v37 = {
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 0),
		LayoutOrder = 1,
		BackgroundTransparency = 1,
		BorderSizePixel = 0
	}

	local v38 = {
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
	local v39

	if typeof(joined.title) == "string" then
		v39 = React.createElement("TextLabel", {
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
				MaxSize = v6:map(function(p3)
					local v40

					if fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
						v40 = p3 - v13 - v14 - v24
					else
						v40 = p3 - v13 - v14
					end

					if v40 > 0 then
						return Vector2.new(v40, 1e999)
					end

					return nil
				end)
			})
		})
	elseif typeof(joined.title) == "function" then
		v39 = joined.title()
	end

	v38.Title = v39

	v38.SeeAllButton = v11
		and React.createElement(HeaderButton, {
			LayoutOrder = 2,
			Size = UDim2.fromOffset(size_500, size_500),
			image = iconsactionscycleRight
		})
		or nil
	v35.TitleContainer = createElement3("Frame", v37, v38)
	local v40

	if v16 then
		local createElement4 = React.createElement
		local v42 = {}
		v42.LayoutOrder = 2
		v42.Text = v23 and "" or nil
		v42.Size = UDim2.new(1, 0, 0, 0)
		v42.AutomaticSize = Enum.AutomaticSize.Y
		v42.BackgroundTransparency = 1
		v42.BorderSizePixel = 0
		v42.AutoButtonColor = if v23 then false else nil
		local activated2 = React.Event.Activated

		if not v23 then
			v19 = nil
		end

		v42[activated2] = v19
		v42.Active = v23
		v42.Selectable = v23
		v40 = createElement4(v23 and "TextButton" or "Frame", v42, {
			UIListLayout = React.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				FillDirection = Enum.FillDirection.Horizontal,
				Padding = UDim.new(0, v10.Size.Size_50),
				HorizontalAlignment = Enum.HorizontalAlignment.Left,
				VerticalAlignment = Enum.VerticalAlignment.Center
			}),
			Subtitle = React.createElement("TextLabel", {
				LayoutOrder = 1,
				BackgroundTransparency = 1,
				Text = v18,
				AutomaticSize = Enum.AutomaticSize.XY,
				Size = UDim2.new(0, 0, 0, 0),
				FontFace = normalizeFontFace(subtitleTypography.Font),
				TextSize = fontSize,
				TextTransparency = titleColor.Transparency,
				TextColor3 = subtitleColor.Color3,
				TextWrapped = false,
				TextTruncate = Enum.TextTruncate.SplitWord,
				TextXAlignment = Enum.TextXAlignment.Left,
				RichText = v20
			}, {
				UISizeConstraint = React.createElement("UISizeConstraint", {
					MaxSize = v6:map(function(p3)
						local v44

						if fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
							v44 = p3 - v22 - v24
						else
							v44 = p3 - v22
						end

						if v44 > 0 then
							return Vector2.new(v44, 1e999)
						end

						return nil
					end)
				})
			}),
			SubtitleLinkArrow = v21 and React.createElement(
				"Frame",
				{
					LayoutOrder = 2,
					Size = UDim2.fromOffset(v22, v22),
					BackgroundTransparency = 1,
					ClipsDescendants = true
				},
				{
					Icon = React.createElement(HeaderButton, {
						image = iconsactionstruncationCollapse_small,
						Size = UDim2.new(1, v10.Size.Size_50, 1, v10.Size.Size_50),
						Rotation = 90,
						Position = UDim2.fromScale(0.5, 0.5),
						AnchorPoint = Vector2.new(0.5, 0.5)
					})
				}
			) or nil
		}) or nil
	end

	v35.SubtitleFrame = v40
	local v28 = {
		LeftContentFrame = createElement2(v11 and "TextButton" or "Frame", v30, v35),
		IconWithTooltip = 0,
		HeaderMenu = 0
	}
	local v41

	if v12 then
		local createElement4 = React.createElement
		local v43 = {
			tooltipOrientation = tooltipOrientation.Bottom,
			hoverText = joined.tooltipInfoText,
			triggerPointName = "IconWithTooltip",
			onActivateTooltip = joined.onActivateInfoIcon,
			supportVR = joined.tooltipSupportsVR,
			supportTenFootUi = joined.tooltipSupportsTenFootUi,
			size = UDim2.new(0, size_700, 0, size_700),
			position = 0,
			anchorPoint = 0
		}

		local v44 = if v16 then UDim2.new(
			1,
			not fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint and 0 or -v24,
			0,
			0
		) else UDim2.new(
			1,
			not fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint and 0 or -v24,
			0.5,
			0
		)
		v43.position = v44

		local v45 = if v16 then Vector2.new(1, 0) else Vector2.new(1, 0.5)
		v43.anchorPoint = v45
		v41 = createElement4(iconWithTooltip, v43) or nil
	end

	v28.IconWithTooltip = v41
	local v42

	if fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint and menuItems then
		local createElement4 = React.createElement
		local v44 = {
			Size = UDim2.fromOffset(size_1000, 0),
			BackgroundTransparency = 1,
			Position = 0,
			AnchorPoint = 0
		}

		local v45 = if v16 then UDim2.fromScale(1, 0) else UDim2.fromScale(1, 0.5)
		v44.Position = v45
		local v46 = if v16 then Vector2.new(1, 0) else Vector2.new(1, 0.5)
		v44.AnchorPoint = v46

		local createElement5 = React.createElement

		local v50 = if v16 then Vector2.zero else Vector2.new(0, 0.5)
		v42 = createElement4("Frame", v44, {
			Menu = createElement5(CollectionHeaderMenu, { menuItems = menuItems, anchorPoint = v50 })
		})
	end

	v28.HeaderMenu = v42
	return createElement("Frame", v26, v28)
end

return React.memo(CollectionHeader)
