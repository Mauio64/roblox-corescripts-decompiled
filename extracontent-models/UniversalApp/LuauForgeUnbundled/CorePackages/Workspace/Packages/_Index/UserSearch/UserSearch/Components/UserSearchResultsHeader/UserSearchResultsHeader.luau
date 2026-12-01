local React = require("@game/CorePackages/Workspace/Packages/_Workspace/UserSearch/React")
local collectionHeader = require("@game/CorePackages/Workspace/Packages/_Workspace/UserSearch/CollectionViews").CollectionHeader

local view = require("@game/CorePackages/Workspace/Packages/_Workspace/UserSearch/Foundation").View

local useGetPersonalizationSettingItem = require("@game/CorePackages/Workspace/Packages/_Workspace/UserSearch/SocialCommon").Hooks.useGetPersonalizationSettingItem

local function openPersonalizationSettings(p2)
	local AccountSettingsEntryPoints = require("@game/CorePackages/Workspace/Packages/_Workspace/UserSearch/AccountSettingsEntryPoints")
	AccountSettingsEntryPoints.openAccountSettings(AccountSettingsEntryPoints.Page.PersonalizedRecommendations, {
		surfaceKey = p2
	})
end

local function UserSearchResultsHeader(props)
	local v5 = useGetPersonalizationSettingItem({
		surfaceKey = props.personalizationSettingsSurfaceKey or "",
		openPersonalizationSettings = openPersonalizationSettings
	})

	local v6 = React.useMemo(function()
		if v5 then
			return { v5 }
		end

		return nil
	end, { v5 })

	if v6 then
		return React.createElement(view, {
			tag = "size-full-0 auto-y",
			LayoutOrder = props.layoutOrder
		}, {
			Header = React.createElement(collectionHeader, {
				title = props.title,
				menuItems = v6
			})
		})
	end

	return nil
end

return UserSearchResultsHeader
