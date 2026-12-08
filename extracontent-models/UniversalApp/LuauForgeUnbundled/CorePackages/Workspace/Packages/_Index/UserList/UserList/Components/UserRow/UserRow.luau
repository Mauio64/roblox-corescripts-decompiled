local React = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/Foundation")
local convertToFoundationPresenceEnum = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/SocialCommon").Utils.convertToFoundationPresenceEnum
require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Common/Types")
local Enums = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Common/Enums")
local useUserDataValues = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Hooks/useUserDataValues")
local useRowCtaFromClientActions = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Hooks/useRowCtaFromClientActions")
local useContextualInfoFromSource = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Hooks/useContextualInfoFromSource")
local BaseRow = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Components/UserRow/BaseRow")
local useIsRobloxSubscriber = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserProfiles").Hooks.useIsRobloxSubscriber
local fFlagEnableBlackbirdCheck = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/SharedFlags").FFlagEnableBlackbirdCheck

local contextInfoTypes = Enums.ContextInfoTypes

local fFlagUserListCtaIntegrationEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/SharedFlags").FFlagUserListCtaIntegrationEnabled
local fFlagUserListSurfaceExtensions = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/SharedFlags").FFlagUserListSurfaceExtensions
local fFlagProfilePlatformSeededPymk = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/SharedFlags").FFlagProfilePlatformSeededPymk
local fFlagUserListClientRowProps = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/SharedFlags").FFlagUserListClientRowProps

local function fn() end

local function UserRow(props)
	local v5 = useUserDataValues(props.entityId)
	local v6

	if fFlagEnableBlackbirdCheck then
		local v8 = if props.entityId then props.entityId else nil
		v6 = useIsRobloxSubscriber(v8)
	end

	local combinedName = if v5.combinedName ~= "" then v5.combinedName else nil

	local v7 = not props.configs or props.configs.showSubtitle == nil or props.configs.showSubtitle

	local v8 = if v5.username ~= "" then `@{v5.username}` else nil
	local v9 = if v7 then v8 else nil
	local v10 = not props.configs or props.configs.showPresence == nil or props.configs.showPresence

	local v11 = Foundation.Enums.UserPresence.None

	if v10 and props.presence then
		v11 = convertToFoundationPresenceEnum(props.presence)
	end

	local v12

	if props.loadingState and props.loadingState.title ~= nil then
		v12 = props.loadingState.title
	else
		v12 = v5.isLoading
	end

	local v13

	if props.loadingState and props.loadingState.subtitle ~= nil then
		v13 = props.loadingState.subtitle
	else
		v13 = v5.isLoading
	end

	local v14

	if fFlagUserListClientRowProps then
		v14 = props.loadingState and props.loadingState.contextualInfo

		if not v14 then
			if props.contextualInfo == nil and props.contextualInfoSource ~= nil then
				v14 = props.contextualInfoSource.type == contextInfoTypes.Loading
			else
				v14 = false
			end
		end
	else
		v14 = props.loadingState and props.loadingState.contextualInfo
	end

	local v15 = props.configs
		and props.configs.showUsernameAsContextualFallback
		and not props.contextualInfo
		and { text = v8 }
		or props.contextualInfo

	local createElement = React.createElement
	local v17 = {
		userId = props.entityId,
		userPresenceType = v11,
		title = combinedName,
		subtitle = v9,
		layoutMode = props.layoutMode,
		rowSize = 0,
		onActivated = 0,
		isTitleLoading = 0,
		isSubtitleLoading = 0,
		isContextualInfoLoading = 0,
		contextualInfo = 0,
		primaryCta = 0,
		secondaryCta = 0,
		shouldShowNewIndicator = 0,
		ctaLoading = 0,
		trailingContent = 0,
		layoutOrder = 0,
		trustedConnectionIndicatorEnabled = 0,
		isRobloxSubscriber = 0,
		disableRowActivation = 0,
		textTruncation = 0
	}
	local v18 = if fFlagUserListClientRowProps then props.rowSize else nil
	v17.rowSize = v18
	v17.onActivated = props.onActivated
	v17.isTitleLoading = v12
	v17.isSubtitleLoading = v13
	v17.isContextualInfoLoading = v14
	v17.contextualInfo = v15
	v17.primaryCta = props.primaryCta
	v17.secondaryCta = props.secondaryCta
	v17.shouldShowNewIndicator = props.shouldShowNewIndicator
	local v19 = if fFlagUserListCtaIntegrationEnabled then props.ctaLoading else nil
	v17.ctaLoading = v19
	v17.trailingContent = props.trailingContent
	v17.layoutOrder = props.layoutOrder
	v17.trustedConnectionIndicatorEnabled = (not (fFlagUserListSurfaceExtensions and props.configs) or props.configs.showTrustedFriendIndicator ~= false)
		and props.layoutMode == Enums.RowLayoutMode.Wide

	if not fFlagEnableBlackbirdCheck then
		v6 = nil
	end

	v17.isRobloxSubscriber = v6
	local v21 = if fFlagUserListSurfaceExtensions and props.configs then props.configs.disableRowActivation else nil
	v17.disableRowActivation = v21

	local v22 = if fFlagProfilePlatformSeededPymk and props.configs then props.configs.textTruncation else nil
	v17.textTruncation = v22
	return createElement(BaseRow, v17)
end

local function UserRowWithContextualInfoSource(p2)
	local v5 = useContextualInfoFromSource(p2.contextualInfoSource)

	if v5 == nil then
		return React.createElement(UserRow, p2)
	end

	local clone = table.clone(p2)
	clone.contextualInfo = v5
	return React.createElement(UserRow, clone)
end

local function renderUserRow(p2)
	if p2.contextualInfo == nil and p2.contextualInfoSource ~= nil then
		return React.createElement(UserRowWithContextualInfoSource, p2)
	end

	return React.createElement(UserRow, p2)
end

local function UserRowWithClientActions(data)
	local v5 = useRowCtaFromClientActions({
		userId = data.entityId,
		primaryClientAction = data.primaryClientAction,
		secondaryClientAction = data.secondaryClientAction,
		onClientActionSuccess = data.onClientActionSuccess,
		showToast = data.showToast or fn,
		friendshipOriginSourceType = data.friendshipOriginSourceType
	})

	local clone = table.clone(data)
	clone.primaryCta = v5.primaryCta
	clone.secondaryCta = v5.secondaryCta
	return renderUserRow(clone)
end

local function UserRowWithOptionalClientProps(p2)
	if p2.primaryClientAction == nil and p2.secondaryClientAction == nil then
		return renderUserRow(p2)
	end

	return React.createElement(UserRowWithClientActions, p2)
end

if fFlagUserListClientRowProps then
	return (React.memo(UserRowWithOptionalClientProps))
end

return (React.memo(UserRow))
