local React = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/React")
local Enums = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Common/Enums")
require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Common/Types")

local UserRow = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Components/UserRow/UserRow")
local ContactRow = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Components/UserRow/ContactRow")

local fFlagUserListCtaIntegrationEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/SharedFlags").FFlagUserListCtaIntegrationEnabled
local fFlagUserListClientRowProps = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/SharedFlags").FFlagUserListClientRowProps

local function EntityRow(props)
	local entity = props.entity

	local v5 = React.useCallback(function()
		if props.onActivated then
			props.onActivated(entity.id, entity.type)
		end
	end, { props.onActivated, entity.id, entity.type })
	local v6

	if props.layoutMode == Enums.LayoutMode.Horizontal then
		v6 = Enums.RowLayoutMode.Compact
	else
		v6 = Enums.RowLayoutMode.Wide
	end

	if entity.type == Enums.EntityType.Contact then
		return React.createElement(ContactRow, {
			entityId = entity.id,
			layoutMode = v6,
			onActivated = v5,
			layoutOrder = props.layoutOrder,
			primaryCta = props.primaryCta,
			secondaryCta = props.secondaryCta,
			contextualInfo = props.contextualInfo,
			loadingState = props.loadingState,
			trailingContent = props.trailingContent,
			configs = props.configs
		})
	end

	local createElement = React.createElement
	local v8 = {
		entityId = entity.id,
		layoutMode = v6,
		onActivated = v5,
		primaryCta = props.primaryCta,
		secondaryCta = props.secondaryCta,
		ctaLoading = 0,
		contextualInfo = 0,
		layoutOrder = 0,
		loadingState = 0,
		presence = 0,
		shouldShowNewIndicator = 0,
		trailingContent = 0,
		configs = 0,
		primaryClientAction = 0,
		secondaryClientAction = 0,
		onClientActionSuccess = 0,
		contextualInfoSource = 0,
		rowSize = 0,
		showToast = 0,
		friendshipOriginSourceType = 0
	}
	local v9 = if fFlagUserListCtaIntegrationEnabled then props.ctaLoading else nil
	v8.ctaLoading = v9
	v8.contextualInfo = props.contextualInfo
	v8.layoutOrder = props.layoutOrder
	v8.loadingState = props.loadingState
	v8.presence = props.presence
	v8.shouldShowNewIndicator = props.shouldShowNewIndicator
	v8.trailingContent = props.trailingContent
	v8.configs = props.configs
	local v10 = if fFlagUserListClientRowProps then props.primaryClientAction else nil
	v8.primaryClientAction = v10
	local v11 = if fFlagUserListClientRowProps then props.secondaryClientAction else nil
	v8.secondaryClientAction = v11
	local v12 = if fFlagUserListClientRowProps then props.onClientActionSuccess else nil
	v8.onClientActionSuccess = v12
	local v13 = if fFlagUserListClientRowProps then props.contextualInfoSource else nil
	v8.contextualInfoSource = v13
	local v14 = if fFlagUserListClientRowProps then props.rowSize else nil
	v8.rowSize = v14
	local v15 = if fFlagUserListClientRowProps then props.showToast else nil
	v8.showToast = v15
	local v16 = if fFlagUserListClientRowProps then props.friendshipOriginSourceType else nil
	v8.friendshipOriginSourceType = v16
	return createElement(UserRow, v8)
end

return React.memo(EntityRow)
