local NavigationRodux = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/NavigationRodux")
local RoactNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RoactNavigation")
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RobloxAppEnums").AppPage
local fFlagSignalsNavP2NavigationPrimitives = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagSignalsNavP2NavigationPrimitives
local navigationCommands

if fFlagSignalsNavP2NavigationPrimitives then
	navigationCommands = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RobloxAppNavigation").NavigationCommands
else
	navigationCommands = nil
end

local function homeAction()
	local tempRnSwitchNavigatorName = NavigationRodux.Constants.TempRnSwitchNavigatorName
	return RoactNavigation.Actions.navigate({
		routeName = tempRnSwitchNavigatorName,
		key = tempRnSwitchNavigatorName,
		action = RoactNavigation.Actions.navigate({
			routeName = appPage.Home,
			key = appPage.Home
		})
	})
end

local function navigateToGroupPage(p2, callback)
	if fFlagSignalsNavP2NavigationPrimitives then
		navigationCommands.resetStack({
			{ routeName = appPage.Home, key = appPage.Home },
			navigationCommands.fromLegacyPage(p2)
		}, {
			wrapAction = function(p3, p4)
				if p4.routeName == appPage.Home then
					return (homeAction())
				end

				return nil
			end
		})
	else
		callback(NavigationRodux.Thunks.RNAdapterThunk.new("NavigateToCommunityPage", function(object, callback2)
			if object:getState().Navigation.lockNavigationActions then
				return
			end

			local v5 = { detail = p2.detail, extraProps = p2.extraProps }
			object:dispatch(NavigationRodux.Thunks.SetNavigationLocked(true))
			callback2(RoactNavigation.StackActions.reset({
				index = 2,
				actions = {
					homeAction(),
					RoactNavigation.Actions.navigate({ routeName = appPage.Groups, params = v5 })
				}
			}))
		end))
	end
end

return navigateToGroupPage
