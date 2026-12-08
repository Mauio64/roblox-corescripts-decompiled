local React = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/React")
local userTile = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/UserTile").UserTile
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/Foundation")
require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Common/Types")
local Enums = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Common/Enums")
local Constants = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Common/Constants")
local TextKeys = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Common/TextKeys")
local getRowSizeSpec = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Components/UserRow/getRowSizeSpec")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/Localization").Hooks.useLocalization

local fFlagFriendsPageViewBtnEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/SharedFlags").FFlagFriendsPageViewBtnEnabled
local fFlagEnableBlackbirdCheck = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/SharedFlags").FFlagEnableBlackbirdCheck
local fFlagUserListCtaIntegrationEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/SharedFlags").FFlagUserListCtaIntegrationEnabled
local fFlagUserListSurfaceExtensions = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/SharedFlags").FFlagUserListSurfaceExtensions
local fFlagUserListClientRowProps = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/SharedFlags").FFlagUserListClientRowProps
local fFlagUserListInviteCta = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/SharedFlags").FFlagUserListInviteCta
local fFlagProfilePlatformSeededPymk = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/SharedFlags").FFlagProfilePlatformSeededPymk
local fFlagUserListXSmallRow = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/SharedFlags").FFlagUserListXSmallRow

local view = Foundation.View
local button = Foundation.Button
local buttonVariant = Foundation.Enums.ButtonVariant
local inputSize = Foundation.Enums.InputSize
local iconButton = Foundation.IconButton
local iconSize = Foundation.Enums.IconSize
local skeleton = Foundation.Skeleton
local radius = Foundation.Enums.Radius
local statusIndicator = Foundation.StatusIndicator
local statusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant
local useTokens = Foundation.Hooks.useTokens
local fillBehavior = Foundation.Enums.FillBehavior
local iconName = Foundation.Enums.IconName

local v5 = {
	Accept = iconName.Check,
	Add = iconName.PersonPlus,
	Chat = iconName.SpeechBubbleAlignCenter,
	Join = iconName.PlaySmall,
	Dismiss = iconName.X,
	Pending = iconName.PersonPlus,
	View = iconName.CircleI,
	Invite = iconName.CircleI,
	Invited = iconName.CircleI
}

local v6 = {
	SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
	SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
	SelectionBehaviorUp = Enum.SelectionBehavior.Escape,
	SelectionBehaviorDown = Enum.SelectionBehavior.Escape
}

local function BaseRow(props)
	local v7 = useTokens()
	local v8 = fFlagUserListSurfaceExtensions and props.disableRowActivation == true

	local v9 = Constants.USER_ROW_HEIGHT
	local v10, v11

	if fFlagUserListXSmallRow or not fFlagUserListClientRowProps then
		v10 = false
		v11 = false
	else
		v11 = props.layoutMode == Enums.RowLayoutMode.Wide and props.rowSize == Enums.RowSize.Small
		local v12

		if props.isContextualInfoLoading == true then
			v12 = true
		else
			v12 = not (props.contextualInfo == nil) and props.contextualInfo.text ~= nil
		end

		v10 = v11 and v12

		if v11 then
			v9 = if v12 then v7.Size.Size_1400 else v7.Size.Size_1000
		end
	end

	local v12, icon

	if fFlagUserListXSmallRow then
		local v13

		if props.isContextualInfoLoading == true then
			v13 = true
		else
			v13 = not (props.contextualInfo == nil) and props.contextualInfo.text ~= nil
		end

		v12 = React.useMemo(function()
			local layoutMode = props.layoutMode
			local v16 = if fFlagUserListClientRowProps then props.rowSize else nil
			return getRowSizeSpec(v7, layoutMode, v16, v13)
		end, { v7, props.layoutMode, props.rowSize, v13 })

		if v12.iconOnlyPrimaryCta and props.primaryCta then
			icon = props.primaryCta.icon or v5[props.primaryCta.type]
		end
	end

	local v14 = {
		["Accept"] = TextKeys.Accept,
		Add = TextKeys.Add,
		Chat = TextKeys.Chat,
		Join = TextKeys.Join,
		Pending = TextKeys.Pending
	}
	local invite = Enums.ButtonTypes.Invite
	local v15 = if fFlagUserListInviteCta then TextKeys.Invite else nil
	v14[invite] = v15
	local invited = Enums.ButtonTypes.Invited
	local v16 = if fFlagUserListInviteCta then TextKeys.Invited else nil
	v14[invited] = v16
	local view2 = Enums.ButtonTypes.View
	local v17 = if fFlagFriendsPageViewBtnEnabled or fFlagUserListCtaIntegrationEnabled then TextKeys.View else nil
	v14[view2] = v17
	local v18 = useLocalization(v14)

	local createElement = React.createElement
	local v20 = { LayoutOrder = props.layoutOrder, tag = 0 }
	local v22

	if fFlagUserListXSmallRow then
		v22 = v12.rowPadding == "Standard"
	elseif fFlagUserListClientRowProps then
		v22 = props.layoutMode == Enums.RowLayoutMode.Wide and not v10
	else
		v22 = props.layoutMode == Enums.RowLayoutMode.Wide
	end

	if fFlagUserListXSmallRow then
		v10 = v12.rowPadding == "TrimmedBottom"
	elseif not fFlagUserListClientRowProps then
		v10 = nil
	end

	v20.tag = {
		["size-full-0 auto-y align-y-center"] = true,
		["row gap-medium padding-top-medium padding-bottom-medium padding-right-xsmall flex-x-between"] = v22,
		["row flex-x-between gap-medium padding-bottom-xsmall padding-right-xsmall padding-top-medium"] = v10,
		["col gap-small padding-medium bg-surface-100 radius-medium"] = props.layoutMode == Enums.RowLayoutMode.Compact
	}

	local createElement2 = React.createElement
	local v24 = {
		tag = {
			fill = props.layoutMode == Enums.RowLayoutMode.Wide,
			["size-full-0 auto-y"] = props.layoutMode == Enums.RowLayoutMode.Compact
		},
		Size = 0,
		LayoutOrder = 1
	}
	local udim

	if fFlagUserListXSmallRow then
		if v12.tileHeight then
			udim = UDim2.fromOffset(0, v12.tileHeight)
		end
	elseif fFlagUserListClientRowProps then
		if props.layoutMode == Enums.RowLayoutMode.Wide then
			udim = UDim2.new(0, 0, 0, v9)
		end
	elseif props.layoutMode == Enums.RowLayoutMode.Wide then
		udim = UDim2.new(0, 0, 0, Constants.USER_ROW_HEIGHT)
	end

	v24.Size = udim

	local createElement3 = React.createElement
	local v27 = {
		userId = props.userId or "",
		avatarThumbnailUrl = props.avatarThumbnailUrl,
		userPresenceType = props.userPresenceType or Foundation.Enums.UserPresence.None,
		title = props.title,
		subtitle = props.subtitle,
		layoutMode = props.layoutMode,
		onActivated = 0,
		selectable = 0,
		isTitleLoading = 0,
		isSubtitleLoading = 0,
		contextualInfo = 0,
		isContextualInfoLoading = 0,
		avatarSize = 0,
		subtitleStyle = 0,
		trustedConnectionIndicatorEnabled = 0,
		isRobloxSubscriber = 0,
		customTextTruncation = 0,
		hideAvatar = 0
	}
	local v28 = if not v8 then props.onActivated else nil
	v27.onActivated = v28
	v27.selectable = not v8 and (props.selectable == nil or props.selectable)

	v27.isTitleLoading = props.isTitleLoading
	v27.isSubtitleLoading = props.isSubtitleLoading
	v27.contextualInfo = props.contextualInfo and props.contextualInfo.text
	v27.isContextualInfoLoading = props.isContextualInfoLoading
	local v30

	if fFlagUserListXSmallRow then
		v30 = v12.avatarSize
	elseif fFlagUserListClientRowProps then
		if props.layoutMode == Enums.RowLayoutMode.Compact then
			v30 = UDim2.new(0, v7.Size.Size_1400, 0, v7.Size.Size_1400)
		elseif v11 then
			v30 = UDim2.new(0, v7.Size.Size_1000, 0, v7.Size.Size_1000)
		end
	elseif props.layoutMode == Enums.RowLayoutMode.Compact then
		v30 = UDim2.new(0, v7.Size.Size_1400, 0, v7.Size.Size_1400)
	end

	v27.avatarSize = v30
	local bodySmall

	if fFlagUserListXSmallRow then
		if v12.useSmallSubtitle then
			bodySmall = v7.Typography.BodySmall
		end
	elseif fFlagUserListClientRowProps and v11 then
		bodySmall = v7.Typography.BodySmall
	end

	v27.subtitleStyle = bodySmall

	v27.trustedConnectionIndicatorEnabled = props.trustedConnectionIndicatorEnabled
	local v31 = if fFlagEnableBlackbirdCheck then props.isRobloxSubscriber else nil
	v27.isRobloxSubscriber = v31
	local v32 = if fFlagProfilePlatformSeededPymk then props.textTruncation else nil
	v27.customTextTruncation = v32
	local v33 = if fFlagUserListXSmallRow then v12.hideAvatar else nil
	v27.hideAvatar = v33
	local children = {
		UserTileContainer = createElement2(view, v24, {
			UserTile = createElement3(userTile, v27)
		}),
		TrailingSection = 0
	}

	local createElement4 = React.createElement
	local v35 = {
		tag = {
			["gap-xsmall"] = true,
			["row align-y-center auto-xy"] = props.layoutMode == Enums.RowLayoutMode.Wide,
			["col size-full-0 auto-y align-x-center"] = props.layoutMode == Enums.RowLayoutMode.Compact
		},
		LayoutOrder = 2,
		selectionGroup = 0
	}

	local v36 = if v8 and props.layoutMode == Enums.RowLayoutMode.Wide then v6 else nil
	v35.selectionGroup = v36

	local v38 = if props.shouldShowNewIndicator then React.createElement(
		view,
		{ LayoutOrder = 1, tag = "auto-xy padding-right-small" },
		{
			StatusIndicator = React.createElement(statusIndicator, {
				variant = statusIndicatorVariant.Emphasis
			})
		}
	) else nil
	local v39

	if props.primaryCta and props.primaryCta.onActivated then
		if fFlagUserListXSmallRow and icon then
			local createElement5 = React.createElement
			local v41 = {
				icon = icon,
				size = iconSize.Small,
				variant = 0,
				onActivated = 0,
				isDisabled = 0,
				isLoading = 0,
				LayoutOrder = 2
			}

			local v42 = if fFlagFriendsPageViewBtnEnabled or fFlagUserListCtaIntegrationEnabled then props.primaryCta.variant or buttonVariant.SoftEmphasis else buttonVariant.SoftEmphasis
			v41.variant = v42

			v41.onActivated = props.primaryCta.onActivated
			v41.isDisabled = props.primaryCta.isDisabled
			v41.isLoading = props.primaryCta.isLoading
			v39 = createElement5(iconButton, v41)
		elseif props.layoutMode == Enums.RowLayoutMode.Wide then
			local createElement5 = React.createElement

			local v43 = if props.primaryCta.minWidth then Vector2.new(props.primaryCta.minWidth, 0) else nil

			local v44 = if props.primaryCta.maxWidth then Vector2.new(props.primaryCta.maxWidth, 1e999) else nil

			local createElement6 = React.createElement
			local v47 = {
				text = v18[props.primaryCta.type],
				size = inputSize.Small,
				variant = 0,
				onActivated = 0,
				isDisabled = 0,
				isLoading = 0,
				fillBehavior = 0
			}

			local v48 = if fFlagFriendsPageViewBtnEnabled or fFlagUserListCtaIntegrationEnabled then props.primaryCta.variant or buttonVariant.SoftEmphasis else buttonVariant.SoftEmphasis
			v47.variant = v48

			v47.onActivated = props.primaryCta.onActivated
			v47.isDisabled = props.primaryCta.isDisabled
			v47.isLoading = props.primaryCta.isLoading
			v47.fillBehavior = fillBehavior.Fill
			v39 = createElement5(view, {
				LayoutOrder = 2,
				tag = "auto-xy",
				sizeConstraint = { MinSize = v43, MaxSize = v44 }
			}, { Button = createElement6(button, v47) })
		else
			local createElement5 = React.createElement
			local v41 = {
				text = v18[props.primaryCta.type],
				size = inputSize.Small,
				variant = 0,
				onActivated = 0,
				isDisabled = 0,
				isLoading = 0,
				LayoutOrder = 2,
				width = 0
			}

			local v42 = if fFlagFriendsPageViewBtnEnabled or fFlagUserListCtaIntegrationEnabled then props.primaryCta.variant or buttonVariant.SoftEmphasis else buttonVariant.SoftEmphasis
			v41.variant = v42

			v41.onActivated = props.primaryCta.onActivated
			v41.isDisabled = props.primaryCta.isDisabled
			v41.isLoading = props.primaryCta.isLoading

			local v43 = if props.layoutMode == Enums.RowLayoutMode.Compact then UDim.new(1, 0) else nil
			v41.width = v43
			v39 = createElement5(button, v41)
		end
	elseif
		fFlagUserListCtaIntegrationEnabled
		and props.ctaLoading
		and props.layoutMode == Enums.RowLayoutMode.Wide
	then
		local createElement5 = React.createElement

		local fromOffset = UDim2.fromOffset
		local v42

		if fFlagUserListXSmallRow and v12.iconOnlyPrimaryCta then
			v42 = v7.Size.Size_800
		else
			v42 = props.ctaLoading.minWidth or 0
		end

		v39 = createElement5(skeleton, {
			LayoutOrder = 2,
			Size = fromOffset(v42, v7.Size.Size_800),
			radius = radius.Medium
		})
	end

	local v40 = if props.layoutMode == Enums.RowLayoutMode.Wide and props.secondaryCta and props.secondaryCta.icon and props.secondaryCta.onActivated then React.createElement(iconButton, {
		icon = props.secondaryCta.icon,
		size = iconSize.Small,
		variant = buttonVariant.Utility,
		onActivated = props.secondaryCta.onActivated,
		isDisabled = props.secondaryCta.isDisabled,
		isLoading = props.secondaryCta.isLoading,
		LayoutOrder = 3
	}) else nil

	local v41 = if props.layoutMode == Enums.RowLayoutMode.Wide and props.trailingContent then React.createElement(
		view,
		{ tag = "auto-xy", LayoutOrder = 4 },
		{ Content = props.trailingContent }
	) else nil
	children.TrailingSection = createElement4(view, v35, {
		StatusIndicatorContainer = v38,
		PrimaryActionCta = v39,
		SecondaryActionCta = v40,
		TrailingContentWrapper = v41
	})
	return createElement(view, v20, children)
end

return React.memo(BaseRow)
