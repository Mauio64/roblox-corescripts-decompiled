local UserList = script:FindFirstAncestor("UserList")
local parent = UserList.Parent

local React = require(parent.React)
local UserTile = require(parent.UserTile)
local userTile = UserTile.UserTile
local Foundation = require(parent.Foundation)
require(UserList.Common.Types)
local Enums = require(UserList.Common.Enums)
local Constants = require(UserList.Common.Constants)
local TextKeys = require(UserList.Common.TextKeys)
local getRowSizeSpec = require(script.Parent.getRowSizeSpec)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization

local SharedFlags = require(parent.SharedFlags)
local FFlagFriendsPageViewBtnEnabled = SharedFlags.FFlagFriendsPageViewBtnEnabled
local SharedFlags2 = require(parent.SharedFlags)
local FFlagEnableBlackbirdCheck = SharedFlags2.FFlagEnableBlackbirdCheck
local SharedFlags3 = require(parent.SharedFlags)
local FFlagUserListCtaIntegrationEnabled = SharedFlags3.FFlagUserListCtaIntegrationEnabled
local SharedFlags4 = require(parent.SharedFlags)
local FFlagUserListSurfaceExtensions = SharedFlags4.FFlagUserListSurfaceExtensions
local SharedFlags5 = require(parent.SharedFlags)
local FFlagUserListClientRowProps = SharedFlags5.FFlagUserListClientRowProps
local SharedFlags6 = require(parent.SharedFlags)
local FFlagUserListInviteCta = SharedFlags6.FFlagUserListInviteCta
local SharedFlags7 = require(parent.SharedFlags)
local FFlagProfilePlatformSeededPymk = SharedFlags7.FFlagProfilePlatformSeededPymk
local SharedFlags8 = require(parent.SharedFlags)
local FFlagUserListXSmallRow = SharedFlags8.FFlagUserListXSmallRow

local View = Foundation.View
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local IconButton = Foundation.IconButton
local IconSize = Foundation.Enums.IconSize
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local StatusIndicator = Foundation.StatusIndicator
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant
local useTokens = Foundation.Hooks.useTokens
local FillBehavior = Foundation.Enums.FillBehavior
local IconName = Foundation.Enums.IconName

local v = {
	Accept = IconName.Check,
	Add = IconName.PersonPlus,
	Chat = IconName.SpeechBubbleAlignCenter,
	Join = IconName.PlaySmall,
	Dismiss = IconName.X,
	Pending = IconName.PersonPlus,
	View = IconName.CircleI,
	Invite = IconName.CircleI,
	Invited = IconName.CircleI
}

local v2 = {
	SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
	SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
	SelectionBehaviorUp = Enum.SelectionBehavior.Escape,
	SelectionBehaviorDown = Enum.SelectionBehavior.Escape
}

local function BaseRow(props)
	local v3 = useTokens()
	local v4 = FFlagUserListSurfaceExtensions and props.disableRowActivation == true

	local v5 = Constants.USER_ROW_HEIGHT
	local v6, v7

	if FFlagUserListXSmallRow or not FFlagUserListClientRowProps then
		v6 = false
		v7 = false
	else
		if props.layoutMode == Enums.RowLayoutMode.Wide then
			v7 = props.rowSize == Enums.RowSize.Small
		else
			v7 = false
		end

		local v8

		if props.isContextualInfoLoading == true then
			v8 = true
		elseif props.contextualInfo == nil then
			v8 = false
		else
			v8 = props.contextualInfo.text ~= nil
		end

		v6 = v7 and v8

		if v7 then
			v5 = if v8 then v3.Size.Size_1400 else v3.Size.Size_1000
		end
	end

	local v8, icon

	if FFlagUserListXSmallRow then
		local v9

		if props.isContextualInfoLoading == true then
			v9 = true
		elseif props.contextualInfo == nil then
			v9 = false
		else
			v9 = props.contextualInfo.text ~= nil
		end

		v8 = React.useMemo(function()
			local layoutMode = props.layoutMode
			local v10

			if FFlagUserListClientRowProps then
				v10 = props.rowSize
			end

			return getRowSizeSpec(v3, layoutMode, v10, v9)
		end, { v3, props.layoutMode, props.rowSize, v9 })

		if v8.iconOnlyPrimaryCta and props.primaryCta then
			icon = props.primaryCta.icon or v[props.primaryCta.type]
		end
	end

	local v9 = {
		["Accept"] = TextKeys.Accept,
		Add = TextKeys.Add,
		Chat = TextKeys.Chat,
		Join = TextKeys.Join,
		Pending = TextKeys.Pending
	}
	local invite = Enums.ButtonTypes.Invite
	local v10

	if FFlagUserListInviteCta then
		v10 = TextKeys.Invite
	end

	v9[invite] = v10
	local invited = Enums.ButtonTypes.Invited
	local v11

	if FFlagUserListInviteCta then
		v11 = TextKeys.Invited
	end

	v9[invited] = v11
	local view = Enums.ButtonTypes.View
	local v12

	if FFlagFriendsPageViewBtnEnabled or FFlagUserListCtaIntegrationEnabled then
		v12 = TextKeys.View
	end

	v9[view] = v12
	local v13 = useLocalization(v9)

	local createElement = React.createElement
	local v14 = { LayoutOrder = props.layoutOrder, tag = 0 }
	local v15

	if FFlagUserListXSmallRow then
		v15 = v8.rowPadding == "Standard"
	elseif FFlagUserListClientRowProps then
		if props.layoutMode == Enums.RowLayoutMode.Wide then
			v15 = not v6
		else
			v15 = false
		end
	else
		v15 = props.layoutMode == Enums.RowLayoutMode.Wide
	end

	if FFlagUserListXSmallRow then
		v6 = v8.rowPadding == "TrimmedBottom"
	elseif not FFlagUserListClientRowProps then
		v6 = nil
	end

	v14.tag = {
		["size-full-0 auto-y align-y-center"] = true,
		["row gap-medium padding-top-medium padding-bottom-medium padding-right-xsmall flex-x-between"] = v15,
		["row flex-x-between gap-medium padding-bottom-xsmall padding-right-xsmall padding-top-medium"] = v6,
		["col gap-small padding-medium bg-surface-100 radius-medium"] = props.layoutMode == Enums.RowLayoutMode.Compact
	}

	local createElement2 = React.createElement
	local v16 = {
		tag = {
			fill = props.layoutMode == Enums.RowLayoutMode.Wide,
			["size-full-0 auto-y"] = props.layoutMode == Enums.RowLayoutMode.Compact
		},
		Size = 0,
		LayoutOrder = 1
	}
	local udim

	if FFlagUserListXSmallRow then
		if v8.tileHeight then
			udim = UDim2.fromOffset(0, v8.tileHeight)
		end
	elseif FFlagUserListClientRowProps then
		if props.layoutMode == Enums.RowLayoutMode.Wide then
			udim = UDim2.new(0, 0, 0, v5)
		end
	elseif props.layoutMode == Enums.RowLayoutMode.Wide then
		udim = UDim2.new(0, 0, 0, Constants.USER_ROW_HEIGHT)
	end

	v16.Size = udim

	local createElement3 = React.createElement
	local v17 = {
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
	local onActivated

	if not v4 then
		onActivated = props.onActivated
	end

	v17.onActivated = onActivated
	v17.selectable = not v4 and (props.selectable == nil or props.selectable)

	v17.isTitleLoading = props.isTitleLoading
	v17.isSubtitleLoading = props.isSubtitleLoading
	v17.contextualInfo = props.contextualInfo and props.contextualInfo.text
	v17.isContextualInfoLoading = props.isContextualInfoLoading
	local avatarSize

	if FFlagUserListXSmallRow then
		avatarSize = v8.avatarSize
	elseif FFlagUserListClientRowProps then
		if props.layoutMode == Enums.RowLayoutMode.Compact then
			avatarSize = UDim2.new(0, v3.Size.Size_1400, 0, v3.Size.Size_1400)
		elseif v7 then
			avatarSize = UDim2.new(0, v3.Size.Size_1000, 0, v3.Size.Size_1000)
		end
	elseif props.layoutMode == Enums.RowLayoutMode.Compact then
		avatarSize = UDim2.new(0, v3.Size.Size_1400, 0, v3.Size.Size_1400)
	end

	v17.avatarSize = avatarSize
	local bodySmall

	if FFlagUserListXSmallRow then
		if v8.useSmallSubtitle then
			bodySmall = v3.Typography.BodySmall
		end
	elseif FFlagUserListClientRowProps and v7 then
		bodySmall = v3.Typography.BodySmall
	end

	v17.subtitleStyle = bodySmall

	v17.trustedConnectionIndicatorEnabled = props.trustedConnectionIndicatorEnabled
	local isRobloxSubscriber

	if FFlagEnableBlackbirdCheck then
		isRobloxSubscriber = props.isRobloxSubscriber
	end

	v17.isRobloxSubscriber = isRobloxSubscriber
	local customTextTruncation

	if FFlagProfilePlatformSeededPymk then
		customTextTruncation = props.textTruncation
	end

	v17.customTextTruncation = customTextTruncation
	local hideAvatar

	if FFlagUserListXSmallRow then
		hideAvatar = v8.hideAvatar
	end

	v17.hideAvatar = hideAvatar
	local children = {
		UserTileContainer = createElement2(View, v16, { UserTile = createElement3(userTile, v17) }),
		TrailingSection = 0
	}

	local createElement4 = React.createElement
	local v18 = {
		tag = {
			["gap-xsmall"] = true,
			["row align-y-center auto-xy"] = props.layoutMode == Enums.RowLayoutMode.Wide,
			["col size-full-0 auto-y align-x-center"] = props.layoutMode == Enums.RowLayoutMode.Compact
		},
		LayoutOrder = 2,
		selectionGroup = 0
	}
	local selectionGroup

	if v4 and props.layoutMode == Enums.RowLayoutMode.Wide then
		selectionGroup = v2
	end

	v18.selectionGroup = selectionGroup
	local statusIndicatorContainer

	if props.shouldShowNewIndicator then
		statusIndicatorContainer = React.createElement(View, {
			LayoutOrder = 1,
			tag = "auto-xy padding-right-small"
		}, {
			StatusIndicator = React.createElement(StatusIndicator, {
				variant = StatusIndicatorVariant.Emphasis
			})
		})
	end

	local primaryActionCta

	if props.primaryCta and props.primaryCta.onActivated then
		if FFlagUserListXSmallRow and icon then
			local createElement5 = React.createElement
			local v19 = {
				icon = icon,
				size = IconSize.Small,
				variant = 0,
				onActivated = 0,
				isDisabled = 0,
				isLoading = 0,
				LayoutOrder = 2
			}
			local variant

			if FFlagFriendsPageViewBtnEnabled or FFlagUserListCtaIntegrationEnabled then
				variant = props.primaryCta.variant or ButtonVariant.SoftEmphasis
			else
				variant = ButtonVariant.SoftEmphasis
			end

			v19.variant = variant

			v19.onActivated = props.primaryCta.onActivated
			v19.isDisabled = props.primaryCta.isDisabled
			v19.isLoading = props.primaryCta.isLoading
			primaryActionCta = createElement5(IconButton, v19)
		elseif props.layoutMode == Enums.RowLayoutMode.Wide then
			local createElement5 = React.createElement
			local minSize

			if props.primaryCta.minWidth then
				minSize = Vector2.new(props.primaryCta.minWidth, 0)
			end

			local maxSize

			if props.primaryCta.maxWidth then
				maxSize = Vector2.new(props.primaryCta.maxWidth, 1e999)
			end

			local createElement6 = React.createElement
			local v19 = {
				text = v13[props.primaryCta.type],
				size = InputSize.Small,
				variant = 0,
				onActivated = 0,
				isDisabled = 0,
				isLoading = 0,
				fillBehavior = 0
			}
			local variant

			if FFlagFriendsPageViewBtnEnabled or FFlagUserListCtaIntegrationEnabled then
				variant = props.primaryCta.variant or ButtonVariant.SoftEmphasis
			else
				variant = ButtonVariant.SoftEmphasis
			end

			v19.variant = variant

			v19.onActivated = props.primaryCta.onActivated
			v19.isDisabled = props.primaryCta.isDisabled
			v19.isLoading = props.primaryCta.isLoading
			v19.fillBehavior = FillBehavior.Fill
			primaryActionCta = createElement5(View, {
				LayoutOrder = 2,
				tag = "auto-xy",
				sizeConstraint = { MinSize = minSize, MaxSize = maxSize }
			}, { Button = createElement6(Button, v19) })
		else
			local createElement5 = React.createElement
			local v19 = {
				text = v13[props.primaryCta.type],
				size = InputSize.Small,
				variant = 0,
				onActivated = 0,
				isDisabled = 0,
				isLoading = 0,
				LayoutOrder = 2,
				width = 0
			}
			local variant

			if FFlagFriendsPageViewBtnEnabled or FFlagUserListCtaIntegrationEnabled then
				variant = props.primaryCta.variant or ButtonVariant.SoftEmphasis
			else
				variant = ButtonVariant.SoftEmphasis
			end

			v19.variant = variant

			v19.onActivated = props.primaryCta.onActivated
			v19.isDisabled = props.primaryCta.isDisabled
			v19.isLoading = props.primaryCta.isLoading
			local width

			if props.layoutMode == Enums.RowLayoutMode.Compact then
				width = UDim.new(1, 0)
			end

			v19.width = width
			primaryActionCta = createElement5(Button, v19)
		end
	elseif FFlagUserListCtaIntegrationEnabled and props.ctaLoading and props.layoutMode == Enums.RowLayoutMode.Wide then
		local createElement5 = React.createElement
		local v19

		if FFlagUserListXSmallRow and v8.iconOnlyPrimaryCta then
			v19 = v3.Size.Size_800
		else
			v19 = props.ctaLoading.minWidth or 0
		end

		primaryActionCta = createElement5(Skeleton, {
			LayoutOrder = 2,
			Size = UDim2.fromOffset(v19, v3.Size.Size_800),
			radius = Radius.Medium
		})
	end

	local secondaryActionCta

	if
		props.layoutMode == Enums.RowLayoutMode.Wide
		and props.secondaryCta
		and props.secondaryCta.icon
		and props.secondaryCta.onActivated
	then
		secondaryActionCta = React.createElement(IconButton, {
			icon = props.secondaryCta.icon,
			size = IconSize.Small,
			variant = ButtonVariant.Utility,
			onActivated = props.secondaryCta.onActivated,
			isDisabled = props.secondaryCta.isDisabled,
			isLoading = props.secondaryCta.isLoading,
			LayoutOrder = 3
		})
	end

	local trailingContentWrapper

	if props.layoutMode == Enums.RowLayoutMode.Wide and props.trailingContent then
		trailingContentWrapper = React.createElement(View, { tag = "auto-xy", LayoutOrder = 4 }, {
			Content = props.trailingContent
		})
	end

	children.TrailingSection = createElement4(View, v18, {
		StatusIndicatorContainer = statusIndicatorContainer,
		PrimaryActionCta = primaryActionCta,
		SecondaryActionCta = secondaryActionCta,
		TrailingContentWrapper = trailingContentWrapper
	})
	return createElement(View, v14, children)
end

return React.memo(BaseRow)
