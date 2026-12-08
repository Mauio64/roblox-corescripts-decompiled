local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Localization = require(parent.Localization)
local RoactNavigation = require(parent.RoactNavigation)
local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)

require(AvatarWorkshop.Navigation.NavigationTypes)
local ItemSlotsLayout = require(AvatarWorkshop.Components.Layouts.ItemSlotsLayout)
local getActiveRoute = require(AvatarWorkshop.Navigation.getActiveRoute)
local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local getInventorySlots = require(AvatarWorkshop.Utils.getInventorySlots)
local ScreenTitles = require(AvatarWorkshop.Constants.ScreenTitles)

local useLocalization = Localization.Hooks.useLocalization
local useSignalState = SignalsReact.useSignalState

local function SlotsNavigatorView(p)
	local activeRoute = getActiveRoute(p.navigation)
	local v = useSignalState(useSignalState(getAvatarStateStore).getAvatarState)

	local routes = p.navigation.state.routes
	local v2 = useLocalization(ScreenTitles)
	local slots = {}

	local routeNames = {}
	local set = {}

	for _, route in routes do
		for k, v3 in getInventorySlots(route.routeName, v) do
			local id

			if k == 1 then
				id = route.key
			else
				id = `{route.key}_{k}`
			end

			table.insert(slots, {
				id = id,
				text = v2[route.routeName],
				slotType = v3.slotType,
				content = v3.content
			})

			routeNames[id] = route.routeName

			if route.key == activeRoute.key then
				set[id] = true
			end
		end
	end

	local onSlotActivated = React.useCallback(function(value)
		if typeof(value) ~= "string" then
			return
		end

		local v3 = routeNames[value]

		if v3 then
			p.navigation.navigate(v3)
		end
	end, { p.navigation, routeNames })

	local key = p.navigation.state.key
	local testId = not key and "--avatar-workshop-slots" or `--avatar-workshop-slots-{key}`

	return React.createElement(ItemSlotsLayout, {
		slots = slots,
		activeSlotIds = set,
		onSlotActivated = onSlotActivated,
		contentKey = activeRoute.key,
		testId = testId
	}, {
		Content = React.createElement(RoactNavigation.RobloxSwitchView, p)
	})
end

return SlotsNavigatorView
