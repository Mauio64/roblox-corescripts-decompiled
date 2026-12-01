local parent = script:FindFirstAncestor("ProfilePlatform").Parent
local NavigationRodux = require(parent.NavigationRodux)
local RoactNavigation = require(parent.RoactNavigation)
local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local SharedFlags = require(parent.SharedFlags)
local FFlagSignalsNavP2NavigationPrimitives = SharedFlags.FFlagSignalsNavP2NavigationPrimitives
local navigationCommands

if FFlagSignalsNavP2NavigationPrimitives then
	local RobloxAppNavigation = require(parent.RobloxAppNavigation)
	navigationCommands = RobloxAppNavigation.NavigationCommands
else
	navigationCommands = nil
end

local function homeAction()
	local tempRnSwitchNavigatorName = NavigationRodux.Constants.TempRnSwitchNavigatorName
	return RoactNavigation.Actions.navigate({
		routeName = tempRnSwitchNavigatorName,
		key = tempRnSwitchNavigatorName,
		action = RoactNavigation.Actions.navigate({ routeName = AppPage.Home, key = AppPage.Home })
	})
end

local function navigateToGroupPage(p, callback)
	if FFlagSignalsNavP2NavigationPrimitives then
		navigationCommands.resetStack({
			{ routeName = AppPage.Home, key = AppPage.Home },
			navigationCommands.fromLegacyPage(p)
		}, {
			wrapAction = function(_, p2)
				if p2.routeName == AppPage.Home then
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

			local params = { detail = p.detail, extraProps = p.extraProps }
			object:dispatch(NavigationRodux.Thunks.SetNavigationLocked(true))
			callback2(RoactNavigation.StackActions.reset({
				index = 2,
				actions = {
					homeAction(),
					RoactNavigation.Actions.navigate({ routeName = AppPage.Groups, params = params })
				}
			}))
		end))
	end
end

return navigateToGroupPage
