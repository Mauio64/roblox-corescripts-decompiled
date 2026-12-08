local roact = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/dependencies").Roact
local module = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Navigator/MainStackNavigator")
local FriendsLandingHeaderBar = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Components/FriendsLandingHeaderBar")
local isFromConnectionsHub = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Navigator/isFromConnectionsHub")
local Constants = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Common/Constants")

local FFlagFixFriendsListGapInConnectionsHub = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Flags/FFlagFixFriendsListGapInConnectionsHub")

local extended = roact.PureComponent:extend("MainStackNavigatorConnector")

function extended.render(p2)
	local v5 = not isFromConnectionsHub(p2.props.navigation)

	local v6 = roact.createElement(module, { navigation = p2.props.navigation })

	local createFragment = roact.createFragment
	local v7 = {
		layout = roact.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder
		}),
		topBar = 0,
		navigator = 0
	}

	local v8 = if v5 then roact.createElement(FriendsLandingHeaderBar, {
		navigation = p2.props.navigation
	}) else nil
	v7.topBar = v8

	if FFlagFixFriendsListGapInConnectionsHub then
		v6 = roact.createElement("Frame", {
			Size = UDim2.new(1, 0, 1, not v5 and 0 or -Constants.TOP_BAR_HEIGHT),
			BackgroundTransparency = 1,
			LayoutOrder = 1
		}, { MainStackNavigator = v6 })
	end

	v7.navigator = v6
	return createFragment(v7)
end

extended.router = module.router

return extended
