local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local parent = FriendsCalling.Parent

require(parent.FloatingWindow)
local Foundation = require(parent.Foundation)
local React = require(parent.React)
local RoactUtils = require(parent.RoactUtils)
local SignalsReact = require(parent.SignalsReact)

local GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)
local isCallPipShown = require(FriendsCalling.Utils.isCallPipShown)
local CallPipContainer = require(script.Parent.CallPipContainer)

local ColorMode = Foundation.Enums.ColorMode
local FoundationProvider = Foundation.FoundationProvider
local useSelectedTheme = RoactUtils.Hooks.useSelectedTheme
local useSignalState = SignalsReact.useSignalState

local function CallPip(p)
	local call = useSignalState(GetFriendsCallingStore(false).getCall)
	local v = useSelectedTheme()
	local colorMode

	if p.host.followsAppColorMode and v == "light" then
		colorMode = ColorMode.Light
	else
		colorMode = ColorMode.Dark
	end

	local createElement = React.createElement
	local v2

	if not (call == nil or not isCallPipShown(call)) then
		v2 = {}
		v2[call.callId] = React.createElement(CallPipContainer, { call = call, host = p.host })
	end

	return createElement(FoundationProvider, { colorMode = colorMode }, v2)
end

return CallPip
