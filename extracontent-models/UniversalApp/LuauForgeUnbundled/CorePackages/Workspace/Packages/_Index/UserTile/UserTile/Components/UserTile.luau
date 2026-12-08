local React = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/Foundation")
local module3 = require("@game/CorePackages/Workspace/Packages/_Index/UserTile/UserTile/Components/TitleStack")
local Avatar = require("@game/CorePackages/Workspace/Packages/_Index/UserTile/UserTile/Components/Avatar")
local AvatarPile = require("@game/CorePackages/Workspace/Packages/_Index/UserTile/UserTile/Components/AvatarPile")
local view = Foundation.View
local controlState = Foundation.Enums.ControlState
local enums = Foundation.Enums

local LayoutMode = require("@game/CorePackages/Workspace/Packages/_Index/UserTile/UserTile/Enums/LayoutMode")

local FFlagUserTileShowShimmerWhenLoading = require("@game/CorePackages/Workspace/Packages/_Index/UserTile/UserTile/Flags/FFlagUserTileShowShimmerWhenLoading")
local fFlagEnableBlackbirdCheck = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/SharedFlags").FFlagEnableBlackbirdCheck
local fFlagUserTileShowBadges = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/SharedFlags").FFlagUserTileShowBadges
local fFlagSocialCarouselInGamePlayIcon = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/SharedFlags").FFlagSocialCarouselInGamePlayIcon
local fFlagUserTileTitleStackAddExtraInfo = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/SharedFlags").FFlagUserTileTitleStackAddExtraInfo
local fFlagTrustedFriendStarEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/SharedFlags").FFlagTrustedFriendStarEnabled
local fFlagUserListXSmallRow = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/SharedFlags").FFlagUserListXSmallRow

local fFlagProfilePlatformUniformIdentityBadgeSize = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/SharedFlags").FFlagProfilePlatformUniformIdentityBadgeSize

local function UserTile(props)
	local state, setState = React.useState(false)
	local v5 = props.onActivated ~= nil

	local v6 = fFlagTrustedFriendStarEnabled and props.showInsignia == true
	local v7 = React.useCallback(function(p2)
		setState(v5 and (p2 == controlState.Hover or p2 == controlState.Pressed))

		if props.onStateChanged then
			props.onStateChanged(p2)
		end
	end, { props.onActivated, props.onStateChanged })

	local createElement = React.createElement
	local v9 = {
		tag = {
			["size-full"] = true,
			["col align-x-center gap-small"] = props.layoutMode == LayoutMode.compact,
			["row align-y-center gap-medium"] = props.layoutMode == LayoutMode.wide
		},
		selection = { Selectable = props.selectable },
		onStateChanged = v7,
		onActivated = props.onActivated,
		stateLayer = { affordance = enums.StateLayerAffordance.None },
		ref = 0
	}
	local v10 = if fFlagSocialCarouselInGamePlayIcon then props.buttonRef else nil
	v9.ref = v10

	local createElement2 = React.createElement
	local v12 = {
		tag = "size-full aspect-1-1",
		Size = props.avatarSize,
		LayoutOrder = 1,
		Visible = 0
	}

	local v13 = if fFlagUserListXSmallRow and props.hideAvatar then false else nil
	v12.Visible = v13
	local v15

	if not (fFlagUserListXSmallRow and props.hideAvatar) then
		if props.facePileSecondUserId then
			v15 = React.createElement(AvatarPile, {
				layoutOrder = 1,
				primaryUserId = props.userId,
				secondUserId = props.facePileSecondUserId,
				userPresenceType = props.userPresenceType,
				ZIndex = 2,
				hover = state
			})
		else
			local createElement3 = React.createElement
			local v18 = if FFlagUserTileShowShimmerWhenLoading then props.avatarThumbnailUrl else nil
			v15 = createElement3(Avatar, {
				avatarThumbnailUrl = v18,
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
		AvatarThumbnail = createElement2(view, v12, { AvatarComponent = v15 }),
		TitleStack = 0
	}

	local createElement3 = React.createElement
	local v17 = {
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
	local v18 = if fFlagUserTileShowBadges or v6 then props.isVerified else nil
	v17.isVerified = v18
	local v19 = if fFlagUserTileShowBadges then props.isPremium else nil
	v17.isPremium = v19
	local v20 = if fFlagUserTileShowBadges or v6 then props.isRobloxAdmin else nil
	v17.isRobloxAdmin = v20
	local v21 = if fFlagProfilePlatformUniformIdentityBadgeSize or v6 then props.badgeSize else nil
	v17.badgeSize = v21
	v17.subtitle = props.subtitle
	v17.contextualInfo = props.contextualInfo
	v17.contextualInfoIcon = props.contextualInfoIcon
	v17.layoutMode = props.layoutMode
	v17.titleStyle = props.titleStyle
	v17.subtitleStyle = props.subtitleStyle
	v17.contextualInfoStyle = props.contextualInfoStyle

	v17.titleIcon = props.titleIcon
	v17.onSubtitleClicked = props.onSubtitleClicked
	local v22 = if FFlagUserTileShowShimmerWhenLoading then props.isTitleLoading else nil
	v17.isTitleLoading = v22
	local v23 = if FFlagUserTileShowShimmerWhenLoading then props.isSubtitleLoading else nil
	v17.isSubtitleLoading = v23

	local v24 = if FFlagUserTileShowShimmerWhenLoading then props.isContextualInfoLoading else nil
	v17.isContextualInfoLoading = v24

	v17.customTextTruncation = props.customTextTruncation
	v17.isTrustedConnection = props.isTrustedConnection
	v17.trustedConnectionIndicatorEnabled = props.trustedConnectionIndicatorEnabled
	v17.shouldShowUnfilteredChatIndicator = props.shouldShowUnfilteredChatIndicator
	local v25 = if fFlagEnableBlackbirdCheck then props.isRobloxSubscriber else nil
	v17.isRobloxSubscriber = v25
	v17.extraInfo = props.extraInfo
	local v26 = if fFlagUserTileTitleStackAddExtraInfo then props.isExtraInfoLoading else nil
	v17.isExtraInfoLoading = v26
	v17.extraInfoStyle = props.extraInfoStyle
	v17.onExtraInfoClicked = props.onExtraInfoClicked
	local v27 = if fFlagTrustedFriendStarEnabled then props.showInsignia else nil
	v17.showInsignia = v27
	local v28 = if fFlagTrustedFriendStarEnabled then props.showTrustedLabel else nil
	v17.showTrustedLabel = v28
	local v29 = if fFlagTrustedFriendStarEnabled then props.onInsigniaActivated else nil
	v17.onInsigniaActivated = v29
	children.TitleStack = createElement3(module3, v17)
	return createElement(view, v9, children)
end

return UserTile
