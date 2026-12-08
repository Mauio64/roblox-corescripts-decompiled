local userTile = script:FindFirstAncestor("UserTile")
local parent = userTile.Parent
local React = require(parent.React)
local Foundation = require(parent.Foundation)
local TitleStack = require(userTile.Components.TitleStack)
local Avatar = require(userTile.Components.Avatar)
local AvatarPile = require(userTile.Components.AvatarPile)
local View = Foundation.View
local ControlState = Foundation.Enums.ControlState
local Enums = Foundation.Enums

local LayoutMode = require(script.Parent.Parent.Enums.LayoutMode)

local FFlagUserTileShowShimmerWhenLoading = require(userTile.Flags.FFlagUserTileShowShimmerWhenLoading)
local SharedFlags = require(parent.SharedFlags)
local FFlagEnableBlackbirdCheck = SharedFlags.FFlagEnableBlackbirdCheck
local SharedFlags2 = require(parent.SharedFlags)
local FFlagUserTileShowBadges = SharedFlags2.FFlagUserTileShowBadges
local SharedFlags3 = require(parent.SharedFlags)
local FFlagSocialCarouselInGamePlayIcon = SharedFlags3.FFlagSocialCarouselInGamePlayIcon
local SharedFlags4 = require(parent.SharedFlags)
local FFlagUserTileTitleStackAddExtraInfo = SharedFlags4.FFlagUserTileTitleStackAddExtraInfo
local SharedFlags5 = require(parent.SharedFlags)
local FFlagTrustedFriendStarEnabled = SharedFlags5.FFlagTrustedFriendStarEnabled
local SharedFlags6 = require(parent.SharedFlags)
local FFlagUserListXSmallRow = SharedFlags6.FFlagUserListXSmallRow

local SharedFlags7 = require(parent.SharedFlags)
local FFlagProfilePlatformUniformIdentityBadgeSize = SharedFlags7.FFlagProfilePlatformUniformIdentityBadgeSize

local function UserTile(props)
	local state, setState = React.useState(false)
	local v = props.onActivated ~= nil

	local v2 = FFlagTrustedFriendStarEnabled and props.showInsignia == true
	local onStateChanged = React.useCallback(function(p)
		setState(v and (p == ControlState.Hover or p == ControlState.Pressed))

		if props.onStateChanged then
			props.onStateChanged(p)
		end
	end, { props.onActivated, props.onStateChanged })

	local createElement = React.createElement
	local v3 = {
		tag = {
			["size-full"] = true,
			["col align-x-center gap-small"] = props.layoutMode == LayoutMode.compact,
			["row align-y-center gap-medium"] = props.layoutMode == LayoutMode.wide
		},
		selection = { Selectable = props.selectable },
		onStateChanged = onStateChanged,
		onActivated = props.onActivated,
		stateLayer = { affordance = Enums.StateLayerAffordance.None },
		ref = 0
	}
	local ref

	if FFlagSocialCarouselInGamePlayIcon then
		ref = props.buttonRef
	end

	v3.ref = ref

	local createElement2 = React.createElement
	local v4 = {
		tag = "size-full aspect-1-1",
		Size = props.avatarSize,
		LayoutOrder = 1,
		Visible = not (FFlagUserListXSmallRow and props.hideAvatar) and nil
	}
	local avatarComponent

	if not (FFlagUserListXSmallRow and props.hideAvatar) then
		if props.facePileSecondUserId then
			avatarComponent = React.createElement(AvatarPile, {
				layoutOrder = 1,
				primaryUserId = props.userId,
				secondUserId = props.facePileSecondUserId,
				userPresenceType = props.userPresenceType,
				ZIndex = 2,
				hover = state
			})
		else
			local createElement3 = React.createElement
			local avatarThumbnailUrl

			if FFlagUserTileShowShimmerWhenLoading then
				avatarThumbnailUrl = props.avatarThumbnailUrl
			end

			avatarComponent = createElement3(Avatar, {
				avatarThumbnailUrl = avatarThumbnailUrl,
				layoutOrder = 1,
				userId = props.userId,
				userPresenceType = props.userPresenceType,
				ZIndex = 2,
				hover = state,
				backplateStyle = props.backplateStyle,
				includeProfileFrame = props.includeProfileFrame,
				overlayIcon = props.overlayIcon
			})
		end
	end

	local children = {
		AvatarThumbnail = createElement2(View, v4, { AvatarComponent = avatarComponent }),
		TitleStack = 0
	}

	local createElement3 = React.createElement
	local v5 = {
		layoutOrder = 2,
		title = props.title,
		isVerified = 0,
		isPremium = 0,
		isRobloxAdmin = 0,
		badgeSize = 0,
		subtitle = 0,
		contextualInfo = 0,
		contextualInfoIcon = 0,
		layoutMode = 0,
		titleStyle = 0,
		subtitleStyle = 0,
		contextualInfoStyle = 0,
		ZIndex = 1,
		titleIcon = 0,
		onSubtitleClicked = 0,
		isTitleLoading = 0,
		isSubtitleLoading = 0,
		isContextualInfoLoading = 0,
		customTextTruncation = 0,
		isTrustedConnection = 0,
		trustedConnectionIndicatorEnabled = 0,
		shouldShowUnfilteredChatIndicator = 0,
		isRobloxSubscriber = 0,
		extraInfo = 0,
		isExtraInfoLoading = 0,
		extraInfoStyle = 0,
		onExtraInfoClicked = 0,
		showInsignia = 0,
		showTrustedLabel = 0,
		onInsigniaActivated = 0
	}
	local isVerified

	if FFlagUserTileShowBadges or v2 then
		isVerified = props.isVerified
	end

	v5.isVerified = isVerified
	local isPremium

	if FFlagUserTileShowBadges then
		isPremium = props.isPremium
	end

	v5.isPremium = isPremium
	local isRobloxAdmin

	if FFlagUserTileShowBadges or v2 then
		isRobloxAdmin = props.isRobloxAdmin
	end

	v5.isRobloxAdmin = isRobloxAdmin
	local badgeSize

	if FFlagProfilePlatformUniformIdentityBadgeSize or v2 then
		badgeSize = props.badgeSize
	end

	v5.badgeSize = badgeSize
	v5.subtitle = props.subtitle
	v5.contextualInfo = props.contextualInfo
	v5.contextualInfoIcon = props.contextualInfoIcon
	v5.layoutMode = props.layoutMode
	v5.titleStyle = props.titleStyle
	v5.subtitleStyle = props.subtitleStyle
	v5.contextualInfoStyle = props.contextualInfoStyle

	v5.titleIcon = props.titleIcon
	v5.onSubtitleClicked = props.onSubtitleClicked
	local isTitleLoading

	if FFlagUserTileShowShimmerWhenLoading then
		isTitleLoading = props.isTitleLoading
	end

	v5.isTitleLoading = isTitleLoading
	local isSubtitleLoading

	if FFlagUserTileShowShimmerWhenLoading then
		isSubtitleLoading = props.isSubtitleLoading
	end

	v5.isSubtitleLoading = isSubtitleLoading
	local isContextualInfoLoading

	if FFlagUserTileShowShimmerWhenLoading then
		isContextualInfoLoading = props.isContextualInfoLoading
	end

	v5.isContextualInfoLoading = isContextualInfoLoading

	v5.customTextTruncation = props.customTextTruncation
	v5.isTrustedConnection = props.isTrustedConnection
	v5.trustedConnectionIndicatorEnabled = props.trustedConnectionIndicatorEnabled
	v5.shouldShowUnfilteredChatIndicator = props.shouldShowUnfilteredChatIndicator
	local isRobloxSubscriber

	if FFlagEnableBlackbirdCheck then
		isRobloxSubscriber = props.isRobloxSubscriber
	end

	v5.isRobloxSubscriber = isRobloxSubscriber
	v5.extraInfo = props.extraInfo
	local isExtraInfoLoading

	if FFlagUserTileTitleStackAddExtraInfo then
		isExtraInfoLoading = props.isExtraInfoLoading
	end

	v5.isExtraInfoLoading = isExtraInfoLoading
	v5.extraInfoStyle = props.extraInfoStyle
	v5.onExtraInfoClicked = props.onExtraInfoClicked
	local showInsignia

	if FFlagTrustedFriendStarEnabled then
		showInsignia = props.showInsignia
	end

	v5.showInsignia = showInsignia
	local showTrustedLabel

	if FFlagTrustedFriendStarEnabled then
		showTrustedLabel = props.showTrustedLabel
	end

	v5.showTrustedLabel = showTrustedLabel
	local onInsigniaActivated

	if FFlagTrustedFriendStarEnabled then
		onInsigniaActivated = props.onInsigniaActivated
	end

	v5.onInsigniaActivated = onInsigniaActivated
	children.TitleStack = createElement3(TitleStack, v5)
	return createElement(View, v3, children)
end

return UserTile
