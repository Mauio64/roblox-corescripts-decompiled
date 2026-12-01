local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")

local module = require("@luauforge/deferred/fNO")
local localizationRoactContext = require("@luauforge/deferred/fOh").LocalizationRoactContext
require("@luauforge/deferred/fOi")
local module2 = require("@luauforge/deferred/fOj")
local module3 = require("@luauforge/deferred/fOk")
local useDispatch = require("@luauforge/deferred/fOl").Hooks.RoactRodux.useDispatch
local navigateBack = require("@luauforge/deferred/fOm").Thunks.NavigateBack
local useNavigation = require("@luauforge/deferred/fOn").useNavigation
local androidTVExitButtonManager = require("@luauforge/deferred/fOo").AndroidTVExitButtonManager
local module4 = require("@luauforge/deferred/fOc")
local fFlagAndroidTVExitWithB = module4.FFlagAndroidTVExitWithB
local fFlagInternalOnlyStratusBugReportEnabled = module4.FFlagInternalOnlyStratusBugReportEnabled
local fFlagLuaAppStratusBugReportAfterConnect = module4.FFlagLuaAppStratusBugReportAfterConnect
local fFlagLuaAppStratusPassUniverseId = module4.FFlagLuaAppStratusPassUniverseId
local fFlagSignalsNavP3Dispatch = module4.FFlagSignalsNavP3Dispatch
local module5 = require("@luauforge/deferred/fOp")
local fFlagLuaAppCloudClientPlayButtonOffer = module4.FFlagLuaAppCloudClientPlayButtonOffer
local fFlagLuaAppRobloxRealitySurvey = module4.FFlagLuaAppRobloxRealitySurvey
local openRobloxRealitySurveySheet

if fFlagLuaAppRobloxRealitySurvey then
	openRobloxRealitySurveySheet = require("@luauforge/deferred/fOq").OpenRobloxRealitySurveySheet
else
	openRobloxRealitySurveySheet = nil
end

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@luauforge/deferred/fOD").NavigationCommands else nil

local module6 = require("@luauforge/deferred/fOE")
local module7 = require("@luauforge/deferred/fOG")
local module8 = require("@luauforge/deferred/fPo")
require("@luauforge/deferred/fOd")

local signal = module2.createSignal(false)

local v5 = { routes = {} }

local function getStackState(callback)
	if callback == nil then
		return nil
	end

	local v6 = callback()

	if v6 == nil then
		return v5
	end

	return v6.state
end

local function useCloudClientStreamScreenViewModel()
	local v6 = useNavigation()
	local param = v6.getParam("placeId")

	local v7 = if fFlagLuaAppStratusPassUniverseId then v6.getParam("universeId") else nil

	local param2 = v6.getParam("launchSource")
	local param3 = v6.getParam("extraParams")

	local v8 = if fFlagLuaAppCloudClientPlayButtonOffer then v6.getParam("reservationToken") else nil

	local v9 = if fFlagLuaAppCloudClientPlayButtonOffer then v6.getParam("offerKind") else nil
	local v10 = fFlagLuaAppRobloxRealitySurvey and v6.getParam("offerKind") == "RobloxReality"
	local key = if v6.state ~= nil then v6.state.key else nil
	local dangerouslyGetParent = v6._dangerouslyGetParent
	local v11 = useDispatch()

	local state, setState = module.useState(nil)
	local useSignalState = module3.useSignalState
	local v12 = if state then state.getIsLoading else signal
	local v13 = useSignalState(v12)
	local useSignalState2 = module3.useSignalState
	local v14 = if state then state.getIsConnected else signal
	local v15 = useSignalState2(v14)
	local v16, v17 = module.useBinding(0)

	local ref = module.useRef(nil)
	local ref2 = module.useRef(nil)

	local v18 = module.useCallback(function()
		if fFlagSignalsNavP3Dispatch then
			navigationCommands.back(true)
		else
			v11(navigateBack(true))
		end
	end, { v11 })

	local v19 = module.useContext(localizationRoactContext)

	module.useLayoutEffect(function()
		local v20 = {
			navigateBack = v18,
			getStackState = function()
				local v21 = dangerouslyGetParent

				if v21 == nil then
					return nil
				end

				local v22 = v21()

				if v22 == nil then
					return v5
				end

				return v22.state
			end,
			localization = v19,
			onSessionEnded = v10 and function(p2)
				local v23 = { placeId = param, universeId = 0 }

				local v24 = if v7 ~= nil then tostring(v7) else nil
				v23.universeId = v24
				v11(openRobloxRealitySurveySheet(p2, v23))
			end or nil
		}

		local v21 = module7.attach(key, {
			placeId = param,
			universeId = v7,
			launchSource = param2,
			extraParams = param3,
			reservationToken = v8,
			offerKind = v9
		}, v20)

		setState(v21)

		if v21 == nil then
			return nil
		end

		return function()
			module7.detach(v21, v20)
		end
	end, {
		dangerouslyGetParent,
		key,
		param,
		v7,
		param2,
		param3,
		v8,
		v9,
		v10,
		v18,
		v19,
		v11
	})

	module.useEffect(function()
		if state == nil then
			return nil
		end

		local v20 = state
		local function requestNavigateBack()
			module7.requestNavigateBack(v20, "left")
		end
		local showLeaveConfirmationConnection = GuiService.ShowLeaveConfirmation:Connect(requestNavigateBack)
		local v21

		if fFlagAndroidTVExitWithB then
			v21 = androidTVExitButtonManager.register(requestNavigateBack)
		else
			v21 = nil
		end

		return function()
			showLeaveConfirmationConnection:Disconnect()

			if v21 then
				v21()
			end
		end
	end, { state })

	module.useEffect(function()
		if not v13 then
			return
		end

		local v20 = 0
		local heartbeatConnection = RunService.Heartbeat:Connect(function(dt)
			v20 = (v20 + dt * 180) % 360
			v17(v20)
		end)
		return function()
			heartbeatConnection:Disconnect()
		end
	end, { v13 })
	local v20 = state ~= nil
	local v21 = module8(ref, ref2, v20)

	local v22 = {
		isActive = v20,
		displayOrder = module6.SURFACE_DISPLAY_ORDER + 1,
		rootRef = v21,
		inputBlockerRef = ref2,
		isInputBlockerModal = not module5,
		isLoading = v13,
		spinnerRotation = v16,
		showBugReport = 0
	}

	if not fFlagLuaAppStratusBugReportAfterConnect then
		v15 = fFlagInternalOnlyStratusBugReportEnabled
	end

	v22.showBugReport = v15
	return v22
end

return useCloudClientStreamScreenViewModel
