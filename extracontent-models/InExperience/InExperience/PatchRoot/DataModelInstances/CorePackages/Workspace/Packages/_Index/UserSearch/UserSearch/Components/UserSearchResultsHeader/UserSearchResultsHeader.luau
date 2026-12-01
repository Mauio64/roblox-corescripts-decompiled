local parent = script:FindFirstAncestor("UserSearch").Parent

local React = require(parent.React)
local CollectionViews = require(parent.CollectionViews)
local CollectionHeader = CollectionViews.CollectionHeader

local Foundation = require(parent.Foundation)
local View = Foundation.View

local SocialCommon = require(parent.SocialCommon)
local useGetPersonalizationSettingItem = SocialCommon.Hooks.useGetPersonalizationSettingItem

local function openPersonalizationSettings(surfaceKey: string)
	local AccountSettingsEntryPoints = require(parent.AccountSettingsEntryPoints)
	AccountSettingsEntryPoints.openAccountSettings(AccountSettingsEntryPoints.Page.PersonalizedRecommendations, {
		surfaceKey = surfaceKey
	})
end

local function UserSearchResultsHeader(props)
	local v = useGetPersonalizationSettingItem({
		surfaceKey = props.personalizationSettingsSurfaceKey or "",
		openPersonalizationSettings = openPersonalizationSettings
	})

	local menuItems = React.useMemo(function()
		if v then
			return { v }
		end

		return nil
	end, { v })

	if menuItems then
		return React.createElement(View, {
			tag = "size-full-0 auto-y",
			LayoutOrder = props.layoutOrder
		}, {
			Header = React.createElement(CollectionHeader, {
				title = props.title,
				menuItems = menuItems
			})
		})
	end

	return nil
end

return UserSearchResultsHeader
