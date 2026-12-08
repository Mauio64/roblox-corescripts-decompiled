local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Localization = require(parent.Localization)
local RoactNavigation = require(parent.RoactNavigation)
local React = require(parent.React)

require(AvatarWorkshop.Navigation.NavigationTypes)
local ChipsLayout = require(AvatarWorkshop.Components.Layouts.ChipsLayout)
local getActiveRoute = require(AvatarWorkshop.Navigation.getActiveRoute)
local ScreenTitles = require(AvatarWorkshop.Constants.ScreenTitles)

local useLocalization = Localization.Hooks.useLocalization

local function ChipsNavigatorView(p)
	local activeRoute = getActiveRoute(p.navigation)

	local routes = p.navigation.state.routes
	local v = useLocalization(ScreenTitles)
	local chips = {}

	for _, route in routes do
		table.insert(chips, { id = route.key, text = v[route.routeName] })
	end

	local onChipActivated = React.useCallback(function(p2)
		for _, route in routes do
			if route.key == p2 then
				p.navigation.navigate(route.routeName)
				break
			end
		end
	end, { p.navigation, routes })

	return React.createElement(
		ChipsLayout,
		{ chips = chips, activeChipId = activeRoute.key, onChipActivated = onChipActivated },
		{
			Content = React.createElement(RoactNavigation.RobloxSwitchView, p)
		}
	)
end

return ChipsNavigatorView
