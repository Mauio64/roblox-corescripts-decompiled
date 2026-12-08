local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local RoactNavigation = require(parent.RoactNavigation)
local SignalsReact = require(parent.SignalsReact)
local useSignalState = SignalsReact.useSignalState

local AvatarWorkshopPolicyProvider = require(AvatarWorkshop.Components.AvatarWorkshopPolicyProvider)
local WorkshopWindowContext = require(AvatarWorkshop.Contexts.WorkshopWindowContext)
local WorkshopNavigator = require(AvatarWorkshop.Navigation.Navigators.WorkshopNavigator)
local RespawnDialogContainer = require(AvatarWorkshop.Components.Modals.RespawnDialogContainer)
local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local getUiStateStore = require(AvatarWorkshop.Stores.Getters.getUiStateStore)
local respawnAvatar = require(AvatarWorkshop.Utils.respawnAvatar)

local appContainer = RoactNavigation.createAppContainer(WorkshopNavigator)

local function AvatarWorkshopWindow(props)
	local v = useTokens()
	local v2 = useSignalState(getAvatarStateStore)
	local v3 = useSignalState(getUiStateStore)
	local v4 = useSignalState(v3.getIsRespawnDialogOpen)

	React.useEffect(function()
		v2.loadCurrentAvatar()
	end, { v2 })

	local setIsRespawnDialogOpen = v3.setIsRespawnDialogOpen
	React.useEffect(function()
		return function()
			setIsRespawnDialogOpen(false)
		end
	end, { setIsRespawnDialogOpen })

	local getRespawnBehaviour = props.getRespawnBehaviour
	local respawnBehaviorChangedEvent = props.respawnBehaviorChangedEvent
	local state, setState = React.useState(function()
		return getRespawnBehaviour ~= nil and getRespawnBehaviour()
	end)

	React.useEffect(function()
		local eventConnection

		if respawnBehaviorChangedEvent then
			eventConnection = respawnBehaviorChangedEvent.Event:Connect(setState)
		else
			eventConnection = nil
		end

		if getRespawnBehaviour then
			setState((getRespawnBehaviour()))
		end

		return function()
			if eventConnection then
				eventConnection:Disconnect()
			end
		end
	end, { respawnBehaviorChangedEvent, getRespawnBehaviour })

	local v5 = React.useMemo(function()
		return {
			verticalLayout = props.verticalLayout,
			onClose = props.onClose,
			respawnEnabled = state,
			respawn = function()
				if getRespawnBehaviour then
					respawnAvatar(getRespawnBehaviour)
				end
			end
		}
	end, { props.verticalLayout, props.onClose, state, getRespawnBehaviour })

	local createElement = React.createElement
	local v6 = {
		Active = true,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = v.Color.Surface.Surface_100.Color3,
		BackgroundTransparency = v.Color.Surface.Surface_100.Transparency
	}
	local v7 = {
		Corner = React.createElement("UICorner", { CornerRadius = UDim.new(0, v.Radius.Medium) }),
		Navigation = 0
	}

	local createElement2 = React.createElement

	local createElement3 = React.createElement
	local provider = WorkshopWindowContext.Provider

	local v8 = {
		Navigator = React.createElement(appContainer),
		RespawnDialog = 0
	}
	local respawnDialog

	if v4 then
		respawnDialog = React.createElement(RespawnDialogContainer)
	end

	v8.RespawnDialog = respawnDialog
	v7.Navigation = createElement2(AvatarWorkshopPolicyProvider, nil, createElement3(provider, {
		value = v5
	}, v8))
	return createElement("Frame", v6, v7)
end

return AvatarWorkshopWindow
