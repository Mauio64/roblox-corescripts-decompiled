local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)

local GetLibraryStore = require(BuildExperience.Stores.GetLibraryStore)
local WorldTouchControlsView = require(script.Parent.WorldTouchControlsView)
require(BuildExperience.WorldTouchControls.createWorldTouchInput)
local useWorldTouchControlsViewModel = require(script.Parent.useWorldTouchControlsViewModel)

local function toRect(instance) -- 1 equivalent call inferred from this helper
	if instance == nil then
		return nil
	end

	return Rect.new(instance.AbsolutePosition, instance.AbsolutePosition + instance.AbsoluteSize)
end

local function getControlsArea(rect: Rect?, value: number?, value2: number?, rect2: Rect?)
	if rect == nil then
		return nil
	end

	local v = if rect2 == nil then Vector2.zero else rect2.Min
	local v2 = math.max(rect.Min.Y, rect2 == nil and -1e999 or rect2.Min.Y)
	local v3 = math.max(rect.Min.X, rect2 == nil and -1e999 or rect2.Min.X)
	local v4 = math.min(rect.Max.X, value2 or 1e999, rect2 == nil and 1e999 or rect2.Max.X)
	local v5 = math.min(rect.Max.Y, value or 1e999, rect2 == nil and 1e999 or rect2.Max.Y)
	local vector2 = Vector2.new(v3, v2)
	local vector2_2 = Vector2.new(math.max(v3, v4), (math.max(v2, v5)))
	return Rect.new(vector2 - v, vector2_2 - v)
end

local function useScreenRect(screen)
	local useState = React.useState
	local rect = toRect(screen) -- inferred equivalent call
	local state, setState = useState(rect)
	React.useEffect(function()
		if screen == nil then
			setState(nil)
			return nil
		end

		local function update() -- 1 equivalent call inferred from this helper
			setState(toRect(screen))
		end

		update() -- inferred equivalent call
		local v = {
			screen:GetPropertyChangedSignal("AbsolutePosition"):Connect(update),
			screen:GetPropertyChangedSignal("AbsoluteSize"):Connect(update)
		}

		return function()
			for _, connection in v do
				connection:Disconnect()
			end
		end
	end, { screen })
	return state
end

local function WorldTouchControlsContainer(props)
	local libraryStore = GetLibraryStore()
	local v = SignalsReact.useSignalState(libraryStore.getIsOpen)
	local v2 = SignalsReact.useSignalState(libraryStore.getWorldViewportRect)
	local v3 = SignalsReact.useSignalState(libraryStore.getWorldChatTop)
	local v4 = SignalsReact.useSignalState(libraryStore.getWorldChatLeft)

	local v5 = SignalsReact.useSignalState(libraryStore.getWorldCutoutTransitioning)
	local v6 = SignalsReact.useSignalState(libraryStore.getWorldCameraSettling)
	local v7 = useScreenRect(props.screen)
	local userInputService = props.userInputService or game:GetService("UserInputService")

	local v8 = not v and userInputService.TouchEnabled

	if v8 then
		if v2 == nil then
			v8 = false
		else
			v8 = not (v5 or v6)
		end
	end

	local v9 = useWorldTouchControlsViewModel({
		touchInput = props.touchInput,
		isVisible = v8,
		stickRadius = 56,
		userInputService = props.userInputService
	})

	return React.createElement(
		FocusNavigationUtils.FocusRoot,
		{
			surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.PopUp,
			isAutoFocusRoot = true,
			isFocusable = v8
		},
		{
			Controls = React.createElement(WorldTouchControlsView, {
				isVisible = v8,
				area = getControlsArea(v2, v3, v4, v7),
				stickRadius = 56,
				knobOffset = v9.knobOffset,
				opacity = v9.opacity,
				onStickInputBegan = v9.onStickInputBegan,
				onRaiseInputBegan = v9.onRaiseInputBegan,
				onLowerInputBegan = v9.onLowerInputBegan
			})
		}
	)
end

return WorldTouchControlsContainer
