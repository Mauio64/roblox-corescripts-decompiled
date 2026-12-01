require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FloatingWindow")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/React")
local RoactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/RoactUtils")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/SignalsReact")

local GetFriendsCallingStore = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Stores/GetFriendsCallingStore")
local isCallPipShown = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Utils/isCallPipShown")
local CallPipContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Components/CallPip/CallPipContainer")

local colorMode = Foundation.Enums.ColorMode
local foundationProvider = Foundation.FoundationProvider
local useSelectedTheme = RoactUtils.Hooks.useSelectedTheme
local useSignalState = SignalsReact.useSignalState

local function CallPip(p2)
	local v5 = useSignalState(GetFriendsCallingStore(false).getCall)
	local v6 = useSelectedTheme()
	local v7 = if p2.host.followsAppColorMode and v6 == "light" then colorMode.Light else colorMode.Dark

	local createElement = React.createElement
	local v10

	if not (v5 == nil or not isCallPipShown(v5)) then
		v10 = {}
		v10[v5.callId] = React.createElement(CallPipContainer, { call = v5, host = p2.host })
	end

	return createElement(foundationProvider, { colorMode = v7 }, v10)
end

return CallPip
