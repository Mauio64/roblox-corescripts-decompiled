local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ProgressLoading/React")
local module2 = require("@game/CorePackages/Workspace/Packages/_Workspace/ProgressLoading/Foundation")
local module3 = require("@game/CorePackages/Workspace/Packages/_Workspace/ProgressLoading/Localization")
local InExperienceLocales = require("@game/CorePackages/Workspace/Packages/_Index/ProgressLoading/InExperienceLocales")
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/ProgressLoading/Responsive")
local useDeviceInsets = Responsive.useDeviceInsets
local usePreferredInput = Responsive.usePreferredInput
local getBuilderIconForKeycode = module2.Utility.getBuilderIconForKeycode

local TiltLoadingScreenContent = require("@game/CorePackages/Workspace/Packages/_Index/ProgressLoading/ProgressLoading/TiltLoadingScreen/TiltLoadingScreenContent")
local useExperienceLoadingLifecycle = require("@game/CorePackages/Workspace/Packages/_Index/ProgressLoading/ProgressLoading/TiltLoadingScreen/Hooks/useExperienceLoadingLifecycle")
local useDeferredLoadingLifecycle = require("@game/CorePackages/Workspace/Packages/_Index/ProgressLoading/ProgressLoading/TiltLoadingScreen/Hooks/useDeferredLoadingLifecycle")
local Constants = require("@game/CorePackages/Workspace/Packages/_Index/ProgressLoading/ProgressLoading/TiltLoadingScreen/Constants")
local v5 = require("@game/CorePackages/Workspace/Packages/_Index/ProgressLoading/ProgressLoading/TiltLoadingScreen/isTiltLoadingScreenEnabled")()
local fFlagIncreaseLoadingScreenOrder = require("@game/CorePackages/Workspace/Packages/_Workspace/ProgressLoading/SharedFlags").FFlagIncreaseLoadingScreenOrder
local fFlagTiltLoadingScreenConsoleHints = require("@game/CorePackages/Workspace/Packages/_Workspace/ProgressLoading/SharedFlags").FFlagTiltLoadingScreenConsoleHints
local fFlagTiltLoadingScreenEnterExitHold = require("@game/CorePackages/Workspace/Packages/_Workspace/ProgressLoading/SharedFlags").FFlagTiltLoadingScreenEnterExitHold
local fFlagTiltLoadingScreenDismissOnLoaded = require("@game/CorePackages/Workspace/Packages/_Workspace/ProgressLoading/SharedFlags").FFlagTiltLoadingScreenDismissOnLoaded
local FFlagTiltLoadingScreenDelayCancelButton = require("@game/CorePackages/Workspace/Packages/_Index/ProgressLoading/ProgressLoading/Flags/FFlagTiltLoadingScreenDelayCancelButton")

local FIntTiltLoadingScreenCancelButtonDelaySeconds = require("@game/CorePackages/Workspace/Packages/_Index/ProgressLoading/ProgressLoading/Flags/FIntTiltLoadingScreenCancelButtonDelaySeconds")
local isPioneerLaunch = require("@game/CorePackages/Workspace/Packages/_Workspace/ProgressLoading/PioneerUtils").isPioneerLaunch

local ContextActionService = game:GetService("ContextActionService")
local LocalizationService = game:GetService("LocalizationService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")

require("@game/CorePackages/Workspace/Packages/_Index/ProgressLoading/ProgressLoading/TiltLoadingScreen/Types")

local function TiltLoadingScreenContainer(props)
	if not v5 then
		return nil
	end

	local v6 = props.deferredJoin ~= nil
	local v7 = useExperienceLoadingLifecycle(not v6, props.milestones, props.onDismissComplete)

	local assetService = if props.deferredJoin then props.deferredJoin.assetService else nil
	local onCancel = props.onCancel
	local v9 = if props.deferredJoin then props.deferredJoin.universeId else nil
	local v10, v11 = useDeferredLoadingLifecycle(v6, assetService, onCancel, v9)

	local reducedMotion = UserGameSettings.ReducedMotion
	local ref = React.useRef(props.onCancel)

	if not v6 then
		v11 = props.onCancel
	end

	ref.current = v11
	local v12 = if fFlagTiltLoadingScreenConsoleHints then usePreferredInput() else nil
	local v13 = fFlagTiltLoadingScreenConsoleHints and v12 == Responsive.Input.Directional
	local v14 = if v13 then getBuilderIconForKeycode(Enum.KeyCode.ButtonB) else nil
	local v15 = useDeviceInsets()
	local v16 = React.useMemo(function()
		return InExperienceLocales.Localization.new(LocalizationService.RobloxLocaleId)
	end, {})

	local v17 = (not fFlagTiltLoadingScreenDismissOnLoaded or v7.isVisible) and true or false

	React.useEffect(function()
		if not v17 or isPioneerLaunch() then
			return
		end

		local contextActionService = props.contextActionService or ContextActionService
		local v18 = false
		contextActionService:BindCoreAction("CancelGameLoad", function(p2, p3)
			if p3 == Enum.UserInputState.Begin then
				v18 = true
			elseif p3 == Enum.UserInputState.End and v18 then
				v18 = false

				if ref.current then
					ref.current(false, true)
				end
			end
		end, false, Enum.KeyCode.ButtonB)

		return function()
			contextActionService:UnbindCoreAction("CancelGameLoad")
		end
	end, { props.contextActionService, v17 })
	local state

	if FFlagTiltLoadingScreenDelayCancelButton then
		local setState
		state, setState = React.useState(false)
		React.useEffect(function()
			local thread = task.delay(FIntTiltLoadingScreenCancelButtonDelaySeconds, setState, true)
			return function()
				task.cancel(thread)
			end
		end, {})
	else
		state = false
	end

	local v18 = React.useMemo(function()
		return { reducedMotion = reducedMotion }
	end, { reducedMotion })
	local v19 = React.useCallback(function()
		if ref.current then
			ref.current(true)
		end
	end, {})

	if not v7.isVisible then
		return nil
	end

	local v20

	if props.deferredJoin then
		v20 = props.deferredJoin.displayOrder
	elseif fFlagIncreaseLoadingScreenOrder then
		v20 = Constants.DISPLAY_ORDER + 1
	else
		v20 = Constants.DISPLAY_ORDER
	end

	local createElement = React.createElement
	local v22 = {
		DisplayOrder = v20,
		OnTopOfCoreBlur = v6,
		IgnoreGuiInset = true,
		ScreenInsets = Enum.ScreenInsets.None,
		ClipToDeviceSafeArea = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	}

	local createElement2 = React.createElement
	local foundationProvider = module2.FoundationProvider
	local v24 = { colorMode = module2.Enums.ColorMode.Dark, preferences = v18 }

	local createElement3 = React.createElement
	local localizationProvider = module3.LocalizationProvider

	local createElement4 = React.createElement
	local v29 = {
		placeId = props.placeId,
		destinationUniverseId = 0,
		milestones = 0,
		reducedMotion = 0,
		isDismissing = 0,
		onEnterComplete = 0,
		isDirectionalInput = 0,
		gamepadCancelIcon = 0,
		showCancelButton = 0,
		chromeReveal = 0,
		onCancel = 0,
		safeAreaInsets = 0
	}
	local v30 = if props.deferredJoin then props.deferredJoin.universeId else nil
	v29.destinationUniverseId = v30

	if not v6 then
		v10 = v7.milestones
	end

	v29.milestones = v10
	v29.reducedMotion = reducedMotion
	v29.isDismissing = v7.isDismissing

	local v31 = if not (v6 or not fFlagTiltLoadingScreenEnterExitHold) then v7.onEnterComplete else nil
	v29.onEnterComplete = v31

	v29.isDirectionalInput = v13
	v29.gamepadCancelIcon = v14

	if not FFlagTiltLoadingScreenDelayCancelButton then
		state = nil
	end

	v29.showCancelButton = state
	v29.chromeReveal = v7.chromeReveal
	v29.onCancel = v19
	v29.safeAreaInsets = v15
	return createElement("ScreenGui", v22, {
		Foundation = createElement2(foundationProvider, v24, {
			Localization = createElement3(localizationProvider, { localization = v16 }, {
				View = createElement4(TiltLoadingScreenContent, v29)
			})
		})
	})
end

return TiltLoadingScreenContainer
