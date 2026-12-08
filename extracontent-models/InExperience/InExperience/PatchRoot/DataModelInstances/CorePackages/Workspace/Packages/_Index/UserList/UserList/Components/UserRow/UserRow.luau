local UserList = script:FindFirstAncestor("UserList")
local parent = UserList.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local SocialCommon = require(parent.SocialCommon)
local convertToFoundationPresenceEnum = SocialCommon.Utils.convertToFoundationPresenceEnum
require(UserList.Common.Types)
local Enums = require(UserList.Common.Enums)
local useUserDataValues = require(UserList.Hooks.useUserDataValues)
local useRowCtaFromClientActions = require(UserList.Hooks.useRowCtaFromClientActions)
local useContextualInfoFromSource = require(UserList.Hooks.useContextualInfoFromSource)
local BaseRow = require(script.Parent.BaseRow)
local UserProfiles = require(parent.UserProfiles)
local useIsRobloxSubscriber = UserProfiles.Hooks.useIsRobloxSubscriber
local SharedFlags = require(parent.SharedFlags)
local FFlagEnableBlackbirdCheck = SharedFlags.FFlagEnableBlackbirdCheck

local ContextInfoTypes = Enums.ContextInfoTypes

local SharedFlags2 = require(parent.SharedFlags)
local FFlagUserListCtaIntegrationEnabled = SharedFlags2.FFlagUserListCtaIntegrationEnabled
local SharedFlags3 = require(parent.SharedFlags)
local FFlagUserListSurfaceExtensions = SharedFlags3.FFlagUserListSurfaceExtensions
local SharedFlags4 = require(parent.SharedFlags)
local FFlagProfilePlatformSeededPymk = SharedFlags4.FFlagProfilePlatformSeededPymk
local SharedFlags5 = require(parent.SharedFlags)
local FFlagUserListClientRowProps = SharedFlags5.FFlagUserListClientRowProps

local function fn() end

local function UserRow(props)
	local v = useUserDataValues(props.entityId)
	local isRobloxSubscriber

	if FFlagEnableBlackbirdCheck then
		local v2

		if props.entityId then
			v2 = props.entityId
		end

		isRobloxSubscriber = useIsRobloxSubscriber(v2)
	end

	local combinedName

	if v.combinedName ~= "" then
		combinedName = v.combinedName
	end

	local v2 = not props.configs or props.configs.showSubtitle == nil or props.configs.showSubtitle
	local text

	if v.username ~= "" then
		text = `@{v.username}`
	end

	local subtitle

	if v2 then
		subtitle = text
	end

	local v3 = not props.configs or props.configs.showPresence == nil or props.configs.showPresence

	local userPresenceType = Foundation.Enums.UserPresence.None

	if v3 and props.presence then
		userPresenceType = convertToFoundationPresenceEnum(props.presence)
	end

	local isTitleLoading

	if props.loadingState and props.loadingState.title ~= nil then
		isTitleLoading = props.loadingState.title
	else
		isTitleLoading = v.isLoading
	end

	local isSubtitleLoading

	if props.loadingState and props.loadingState.subtitle ~= nil then
		isSubtitleLoading = props.loadingState.subtitle
	else
		isSubtitleLoading = v.isLoading
	end

	local isContextualInfoLoading

	if FFlagUserListClientRowProps then
		isContextualInfoLoading = props.loadingState and props.loadingState.contextualInfo

		if not isContextualInfoLoading then
			if props.contextualInfo == nil and props.contextualInfoSource ~= nil then
				isContextualInfoLoading = props.contextualInfoSource.type == ContextInfoTypes.Loading
			else
				isContextualInfoLoading = false
			end
		end
	else
		isContextualInfoLoading = props.loadingState and props.loadingState.contextualInfo
	end

	local contextualInfo = props.configs
		and props.configs.showUsernameAsContextualFallback
		and not props.contextualInfo
		and { text = text }
		or props.contextualInfo

	local createElement = React.createElement
	local v4 = {
		userId = props.entityId,
		userPresenceType = userPresenceType,
		title = combinedName,
		subtitle = subtitle,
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
	local rowSize

	if FFlagUserListClientRowProps then
		rowSize = props.rowSize
	end

	v4.rowSize = rowSize
	v4.onActivated = props.onActivated
	v4.isTitleLoading = isTitleLoading
	v4.isSubtitleLoading = isSubtitleLoading
	v4.isContextualInfoLoading = isContextualInfoLoading
	v4.contextualInfo = contextualInfo
	v4.primaryCta = props.primaryCta
	v4.secondaryCta = props.secondaryCta
	v4.shouldShowNewIndicator = props.shouldShowNewIndicator
	local ctaLoading

	if FFlagUserListCtaIntegrationEnabled then
		ctaLoading = props.ctaLoading
	end

	v4.ctaLoading = ctaLoading
	v4.trailingContent = props.trailingContent
	v4.layoutOrder = props.layoutOrder
	v4.trustedConnectionIndicatorEnabled = (not (FFlagUserListSurfaceExtensions and props.configs) or props.configs.showTrustedFriendIndicator ~= false)
		and props.layoutMode == Enums.RowLayoutMode.Wide

	if not FFlagEnableBlackbirdCheck then
		isRobloxSubscriber = nil
	end

	v4.isRobloxSubscriber = isRobloxSubscriber
	local disableRowActivation

	if FFlagUserListSurfaceExtensions and props.configs then
		disableRowActivation = props.configs.disableRowActivation
	end

	v4.disableRowActivation = disableRowActivation
	local textTruncation

	if FFlagProfilePlatformSeededPymk and props.configs then
		textTruncation = props.configs.textTruncation
	end

	v4.textTruncation = textTruncation
	return createElement(BaseRow, v4)
end

local function UserRowWithContextualInfoSource(p)
	local contextualInfo = useContextualInfoFromSource(p.contextualInfoSource)

	if contextualInfo == nil then
		return React.createElement(UserRow, p)
	end

	local clone = table.clone(p)
	clone.contextualInfo = contextualInfo
	return React.createElement(UserRow, clone)
end

local function renderUserRow(p)
	if p.contextualInfo == nil and p.contextualInfoSource ~= nil then
		return React.createElement(UserRowWithContextualInfoSource, p)
	end

	return React.createElement(UserRow, p)
end

local function UserRowWithClientActions(data)
	local v = useRowCtaFromClientActions({
		userId = data.entityId,
		primaryClientAction = data.primaryClientAction,
		secondaryClientAction = data.secondaryClientAction,
		onClientActionSuccess = data.onClientActionSuccess,
		showToast = data.showToast or fn,
		friendshipOriginSourceType = data.friendshipOriginSourceType
	})

	local clone = table.clone(data)
	clone.primaryCta = v.primaryCta
	clone.secondaryCta = v.secondaryCta
	return renderUserRow(clone)
end

local function UserRowWithOptionalClientProps(p)
	if p.primaryClientAction == nil and p.secondaryClientAction == nil then
		return renderUserRow(p)
	end

	return React.createElement(UserRowWithClientActions, p)
end

if FFlagUserListClientRowProps then
	return (React.memo(UserRowWithOptionalClientProps))
end

return (React.memo(UserRow))
