local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local dependencies = require(FriendsLanding.dependencies)
local roact = dependencies.Roact
local MainStackNavigator = require(FriendsLanding.Navigator.MainStackNavigator)
local FriendsLandingHeaderBar = require(FriendsLanding.Components.FriendsLandingHeaderBar)
local isFromConnectionsHub = require(FriendsLanding.Navigator.isFromConnectionsHub)
local Constants = require(FriendsLanding.Common.Constants)

local FFlagFixFriendsListGapInConnectionsHub = require(FriendsLanding.Flags.FFlagFixFriendsListGapInConnectionsHub)

local extended = roact.PureComponent:extend("MainStackNavigatorConnector")

function extended.render(p)
	local v = not isFromConnectionsHub(p.props.navigation)

	local v2 = roact.createElement(MainStackNavigator, { navigation = p.props.navigation })

	local createFragment = roact.createFragment
	local v3 = {
		layout = roact.createElement("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
		topBar = 0,
		navigator = 0
	}
	local topBar

	if v then
		topBar = roact.createElement(FriendsLandingHeaderBar, { navigation = p.props.navigation })
	end

	v3.topBar = topBar

	if FFlagFixFriendsListGapInConnectionsHub then
		v2 = roact.createElement("Frame", {
			Size = UDim2.new(1, 0, 1, not v and 0 or -Constants.TOP_BAR_HEIGHT),
			BackgroundTransparency = 1,
			LayoutOrder = 1
		}, { MainStackNavigator = v2 })
	end

	v3.navigator = v2
	return createFragment(v3)
end

extended.router = MainStackNavigator.router

return extended
