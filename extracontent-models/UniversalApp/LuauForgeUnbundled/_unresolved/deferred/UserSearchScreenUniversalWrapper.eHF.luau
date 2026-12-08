local userSearchScreen = require("@luauforge/bundled/ezD").UserSearchScreen

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").AppPage

local module = require("@luauforge/deferred/eyO")

local fFlagLuaAppSearchPeopleUnifiedSchemaFields = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppSearchPeopleUnifiedSchemaFields
local ReactFocusNavigation = require(CorePackages.Packages.ReactFocusNavigation)
local useFocusOnMount = require("@luauforge/bundled/eAm").useFocusOnMount

local fFlagUserSearchResultsHeaderEnabled = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUserSearchResultsHeaderEnabled

local function UserSearchScreenUniversalWrapper()
	local v5, v6 = ReactFocusNavigation.useMostRecentOrDefaultFocusBehavior()
	local v7 = useFocusOnMount(v5)
	local v8 = React.useCallback(function(props)
		local searchKeyword = props.searchKeyword
		local shouldShowUserSearchLandingPage = props.shouldShowUserSearchLandingPage
		local searchUuid = props.searchUuid

		local createElement = React.createElement

		local v11 = if fFlagLuaAppSearchPeopleUnifiedSchemaFields then appPage.UserSearch else nil
		local v10 = {
			searchParameters = { searchKeyword = searchKeyword },
			shouldShowUserSearchLandingPage = shouldShowUserSearchLandingPage,
			searchUuid = searchUuid,
			appPage = v11,
			defaultFocusRef = v7,
			resultsHeaderTitle = 0,
			personalizationSettingsSurfaceKey = 0
		}

		local v12 = if fFlagUserSearchResultsHeaderEnabled then props.resultsHeaderTitle else nil
		v10.resultsHeaderTitle = v12

		local v13 = if fFlagUserSearchResultsHeaderEnabled then props.personalizationSettingsSurfaceKey else nil
		v10.personalizationSettingsSurfaceKey = v13
		return createElement(module, v10)
	end, { v7 })

	return React.createElement(userSearchScreen, {
		renderUserSearchResults = v8,
		containerRef = v6
	})
end

return UserSearchScreenUniversalWrapper
