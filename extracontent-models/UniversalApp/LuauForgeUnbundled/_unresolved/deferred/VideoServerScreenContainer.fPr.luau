local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local VideoService = game:GetService("VideoService")
local VoiceChatService = game:GetService("VoiceChatService")
local Players = game:GetService("Players")

local enableAudioPlaybackInApp = require("@luauforge/deferred/fOI").enableAudioPlaybackInApp
require("@luauforge/deferred/fNN")
local overlayScreen = require("@luauforge/deferred/fNP").OverlayScreen
local module = require("@luauforge/deferred/fOF")
local useDeviceType = require("@luauforge/deferred/fOb").useDeviceType
local notificationType = module.NotificationType
local module2 = require("@luauforge/deferred/fOH")
local module3 = require("@luauforge/deferred/fOf")
local module4 = require("@luauforge/deferred/fNO")
local localizationRoactContext = require("@luauforge/deferred/fOh").LocalizationRoactContext
require("@luauforge/deferred/fOi")
local useDispatch = require("@luauforge/deferred/fOl").Hooks.RoactRodux.useDispatch
local experienceService = require("@luauforge/deferred/fOJ").ExperienceService
local navigateBack = require("@luauforge/deferred/fOm").Thunks.NavigateBack
local useNavigation = require("@luauforge/deferred/fOn").useNavigation
local androidTVExitButtonManager = require("@luauforge/deferred/fOo").AndroidTVExitButtonManager
local useAppPolicy = require("@luauforge/deferred/fPs").useAppPolicy
local videoPlaybackCoordinator = require("@luauforge/deferred/fOK").VideoPlaybackCoordinator
local module5 = require("@luauforge/deferred/fPp")
local module6 = require("@luauforge/deferred/fOL")
local module7 = require("@luauforge/deferred/fOc")
local fFlagUseUIOverlayForCloudPlay = module7.FFlagUseUIOverlayForCloudPlay
local fFlagInternalOnlyStratusBugReportEnabled = module7.FFlagInternalOnlyStratusBugReportEnabled
local fFlagLuaAppStratusBugReportAfterConnect = require("@luauforge/deferred/fOc").FFlagLuaAppStratusBugReportAfterConnect
local fFlagLuaAppVideoServerDisplayWakeLock = require("@luauforge/deferred/fOc").FFlagLuaAppVideoServerDisplayWakeLock
local fFlagLuaAppWireAudioDeviceInputOnRequest = require("@luauforge/deferred/fOc").FFlagLuaAppWireAudioDeviceInputOnRequest
local fFlagLuaAppStratusPassUniverseId = require("@luauforge/deferred/fOc").FFlagLuaAppStratusPassUniverseId
local DeviceDisplayService

if fFlagLuaAppVideoServerDisplayWakeLock then
	DeviceDisplayService = game:GetService("DeviceDisplayService")
else
	DeviceDisplayService = nil
end

local engineFeature = game:GetEngineFeature("EnableGameStreamingResolutionReadySignal")
local engineFeature2 = game:GetEngineFeature("StratusReconcileResolutionOnConnect")

local module8 = require("@luauforge/deferred/fPg")
local fFlagAndroidTVExitWithB = require("@luauforge/deferred/fOc").FFlagAndroidTVExitWithB
local module9 = require("@luauforge/deferred/fOp")
local module10 = require("@luauforge/deferred/fPq")
local fFlagSignalsNavP3Dispatch = require("@luauforge/deferred/fOc").FFlagSignalsNavP3Dispatch

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@luauforge/deferred/fOD").NavigationCommands else nil

local v5 = {
	[Enum.KeyCode.Escape] = "NavigateBack",
	[Enum.KeyCode.ButtonB] = "NavigateBack",
	[Enum.KeyCode.ButtonY] = "Search",
	[Enum.KeyCode.Slash] = "Search",
	[Enum.KeyCode.PageUp] = "ScrollUp",
	[Enum.KeyCode.PageDown] = "ScrollDown",
	[Enum.KeyCode.LeftBracket] = "ScrollUp",
	[Enum.KeyCode.RightBracket] = "ScrollDown"
}

local function useUAHotkeySuppressionImpl(p2, p3)
	local v6 = module5.useEventMap(v5, p2)
	local v7 = module4.useMemo(function()
		local result = {}

		for k, v8 in v5 do
			result[v8] = {
				handler = function(p4)
					p4.cancelled = true
				end
			}
		end

		return result
	end, {})
	local v8 = module5.useEventHandlerMap(v7, v6)

	module4.useEffect(function()
		local current = p3.current
		local current2 = p2.current

		if not (current and current2) then
			return
		end

		current2.SelectionGroup = true
		current2.SelectionBehaviorUp = Enum.SelectionBehavior.Stop
		current2.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
		current2.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
		current2.SelectionBehaviorRight = Enum.SelectionBehavior.Stop

		local selectedCoreObject = GuiService.SelectedCoreObject

		if current:IsDescendantOf(CoreGui) then
			GuiService.SelectedCoreObject = current
		end

		local selectedCoreObjectChangedConnection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(function()
			if GuiService.SelectedCoreObject == nil and current:IsDescendantOf(CoreGui) then
				GuiService.SelectedCoreObject = current
			end
		end)

		return function()
			selectedCoreObjectChangedConnection:Disconnect()

			if GuiService.SelectedCoreObject == current then
				if selectedCoreObject and selectedCoreObject:IsDescendantOf(CoreGui) then
					GuiService.SelectedCoreObject = selectedCoreObject
				else
					GuiService.SelectedCoreObject = nil
				end
			end
		end
	end, {})

	return v8
end

local function useFrameRefPassthrough(p2, p3)
	return p2
end

if module10 then
	useFrameRefPassthrough = useUAHotkeySuppressionImpl
end

local module11 = require("@luauforge/deferred/fOe")
local module12 = require("@luauforge/deferred/fPh")
local module13 = require("@luauforge/deferred/fPm")

local function setNativeStatusBarHidden(p2)
	GuiService:BroadcastNotification(
		HttpService:JSONEncode({ hidden = p2 }),
		notificationType.SET_STATUS_BAR_STYLE
	)
end

local function setNativeInGameStreaming(p2)
	GuiService:BroadcastNotification(
		HttpService:JSONEncode({ inGameStreaming = p2 }),
		notificationType.GAME_STREAMING_STATUS_CHANGED
	)
end

local function disconnectRef(p2)
	if p2.current then
		p2.current:Disconnect()
		p2.current = nil
	end
end

local function DeviceOverlayScreen()
	local v6 = useDeviceType()

	return module4.createElement(overlayScreen, { device = v6 })
end

local function VideoServerScreenContainer()
	local v6 = useNavigation()
	local param = v6.getParam("placeId")

	local v7 = if fFlagLuaAppStratusPassUniverseId then v6.getParam("universeId") else nil

	local param2 = v6.getParam("launchSource")
	local param3 = v6.getParam("extraParams")
	local v8 = useDispatch()

	local state, setState = module4.useState(false)
	local state2, setState2

	if fFlagLuaAppStratusBugReportAfterConnect then
		state2, setState2 = module4.useState(false)
	else
		setState2 = function(p2) end

		state2 = false
	end

	local v9, v10 = module4.useBinding(0)

	local v11 = module4.useMemo(function()
		return videoPlaybackCoordinator.new()
	end, {})

	local ref = module4.useRef(nil)
	local ref2 = module4.useRef(nil)
	local ref3 = module4.useRef(nil)
	local ref4 = module4.useRef(nil)
	local ref5 = module4.useRef(nil)

	local ref6 = module4.useRef(nil)
	local ref7 = module4.useRef(nil)
	local v12, v13, v14, v15, v16

	if fFlagLuaAppWireAudioDeviceInputOnRequest then
		v12 = module4.useRef(nil)
		v13 = module4.useRef(nil)
		v14 = module4.useRef(nil)
		v15 = module4.useRef(nil)
		v16 = module4.useRef(nil)
	else
		v13 = { current = nil }
		v12 = { current = nil }

		v14 = { current = nil }
		v15 = { current = nil }
		v16 = { current = nil }
	end

	local ref8 = module4.useRef(nil)

	local v17 = not fFlagUseUIOverlayForCloudPlay and { current = nil } or module4.useRef(nil)
	local ref9 = module4.useRef(nil)
	local ref10 = module4.useRef(nil)
	local ref11 = module4.useRef(0)
	local ref12 = module4.useRef(nil)
	local ref13 = module4.useRef(nil)
	local ref14 = module4.useRef(nil)
	local ref15 = module4.useRef(nil)
	local ref16 = module4.useRef(nil)

	local v18 = not fFlagUseUIOverlayForCloudPlay and { current = nil } or module4.useRef(nil)

	local v19 = not fFlagUseUIOverlayForCloudPlay and { current = nil } or module4.useRef(nil)

	local function getTelemetryContext()
		local current = v19.current
		local telemetryContext = {
			placeId = param,
			universeId = v7,
			sessionType = "cloud",
			isRestyleActive = false,
			sessionElapsedSeconds = 0
		}

		local v20 = if current then os.clock() - current else nil
		telemetryContext.sessionElapsedSeconds = v20
		return telemetryContext
	end

	local v20 = useAppPolicy(function(p2)
		return p2.getThrottleFramerate()
	end)

	local v21 = module4.useCallback(function()
		if fFlagSignalsNavP3Dispatch then
			navigationCommands.back(true)
		else
			v8(navigateBack(true))
		end
	end, { v8 })

	local v22 = module4.useContext(localizationRoactContext)

	local v23 = module4.useCallback(function()
		if ref6.current then
			ref6.current:Destroy()
			ref6.current = nil
		end

		if ref7.current then
			ref7.current:Destroy()
			ref7.current = nil
		end
	end, {})

	local v24 = module4.useCallback(function()
		local current = ref.current
		local current2 = ref3.current
		local current3 = ref4.current
		local current4 = ref5.current

		if not (current and current2 and current3 and current4) then
			return
		end

		v23()
		local wire = Instance.new("Wire")
		wire.SourceInstance = current2
		wire.TargetInstance = current3
		wire.SourceName = "Output"
		wire.TargetName = "Input"
		wire.Parent = current
		ref6.current = wire
		local wire2 = Instance.new("Wire")
		wire2.SourceInstance = current2
		wire2.TargetInstance = current4
		wire2.SourceName = "Output"
		wire2.TargetName = "Input"
		wire2.Parent = current
		ref7.current = wire2
	end, { v23 })
	local v25, v26, v27

	if fFlagLuaAppWireAudioDeviceInputOnRequest then
		v25 = module4.useCallback(function()
			if v13.current then
				v13.current:Destroy()
				v13.current = nil
			end

			if v12.current then
				v12.current:Destroy()
				v12.current = nil
			end

			if v14.current ~= nil then
				VoiceChatService.UseAudioApi = v14.current
				v14.current = nil
			end
		end, {})

		local v28 = module4.useCallback(function()
			local current = ref.current
			local current2 = ref3.current
			local localPlayer = Players.LocalPlayer

			if not (current and current2 and localPlayer) then
				return
			end

			if v12.current and v13.current then
				v12.current.Active = current2.AudioInputActive
				return
			end

			if VoiceChatService.UseAudioApi ~= Enum.AudioApiRollout.Enabled then
				v14.current = VoiceChatService.UseAudioApi
				VoiceChatService.UseAudioApi = Enum.AudioApiRollout.Enabled
			end

			local audioDeviceInput = Instance.new("AudioDeviceInput")
			audioDeviceInput.Player = localPlayer
			audioDeviceInput.Active = current2.AudioInputActive
			audioDeviceInput.Parent = current
			v12.current = audioDeviceInput
			local wire = Instance.new("Wire")
			wire.SourceInstance = audioDeviceInput
			wire.TargetInstance = current2
			wire.SourceName = "Output"
			wire.TargetName = "Input"
			wire.Parent = current
			v13.current = wire
		end, {})

		v26 = module4.useCallback(function()
			local v29 = v15

			if v29.current then
				v29.current:Disconnect()
				v29.current = nil
			end

			local v30 = v16

			if v30.current then
				v30.current:Disconnect()
				v30.current = nil
			end
		end, {})

		v27 = module4.useCallback(function()
			v26()
			local current = ref3.current

			if not current then
				return
			end

			v15.current = current.AudioInputRequested:Connect(v28)
			v16.current = current:GetPropertyChangedSignal("AudioInputActive"):Connect(function()
				if v12.current then
					v12.current.Active = current.AudioInputActive
				end
			end)
		end, { v28, v26 })
	else
		v26 = function() end

		v25 = function() end

		v27 = function() end
	end

	local v28 = module4.useCallback(function()
		if ref8.current then
			ref8.current:Disconnect()
			ref8.current = nil
		end

		if v17.current then
			v17.current:Disconnect()
			v17.current = nil
		end

		ref9.current = nil
	end, {})

	local v29 = module4.useCallback(function()
		if ref13.current then
			ref13.current:Disconnect()
			ref13.current = nil
		end

		if fFlagAndroidTVExitWithB and ref14.current then
			ref14.current()
			ref14.current = nil
		end
	end, {})

	local v30 = module4.useCallback(function()
		v29()
		ref13.current = GuiService.ShowLeaveConfirmation:Connect(function()
			v21()
		end)

		if fFlagAndroidTVExitWithB then
			ref14.current = androidTVExitButtonManager.register(v21)
		end
	end, { v29, v21 })

	local fn = not engineFeature and function() end or module4.useCallback(function()
		if ref15.current then
			ref15.current:Disconnect()
			ref15.current = nil
		end
	end, {})

	local v31 = module4.useCallback(function()
		if ref12.current then
			task.cancel(ref12.current)
			ref12.current = nil
		end
	end, {})

	local v32 = module4.useCallback(function()
		if ref10.current then
			if ref3.current then
				ref3.current:Disconnect()
			end

			task.cancel(ref10.current)
			ref10.current = nil
		end
	end, {})
	local v33

	if fFlagUseUIOverlayForCloudPlay then
		v33 = module4.useCallback(function()
			v28()
			v32()

			if ref3.current then
				ref3.current:Disconnect()
			end

			local joined = { placeId = tonumber(param), referralPage = param2 }

			if param3 then
				joined = module2.Dictionary.join(joined, param3)
			end

			experienceService:LaunchExperience(joined, param2)

			if module8 and engineFeature2 or engineFeature then
				GuiService:BroadcastNotification(
					HttpService:JSONEncode({ inGameStreaming = false }),
					notificationType.GAME_STREAMING_STATUS_CHANGED
				)
			end

			v21()
		end, { param, param2, param3, v21 })
	else
		v33 = nil
	end

	local v35 = module4.useCallback(function()
		v28()
		local current = ref3.current

		if not current then
			return
		end

		if fFlagUseUIOverlayForCloudPlay then
			v17.current = current.Disconnected:Connect(function(p2, p3)
				v28()

				if v18.current then
					v18.current()
					v18.current = nil
				end

				if p2 then
					v21()
					return
				end

				local current2 = v19.current
				local v40 = {
					placeId = param,
					universeId = v7,
					sessionType = "cloud",
					isRestyleActive = false,
					sessionElapsedSeconds = 0
				}

				local v41 = if current2 then os.clock() - current2 else nil
				v40.sessionElapsedSeconds = v41

				module12(v22, v33, v21, v40, p3)
			end)
			return
		end

		ref9.current = current.IsConnected
		ref8.current = current:GetPropertyChangedSignal("IsConnected"):Connect(function()
			local isConnected = current.IsConnected

			if ref9.current == true and isConnected == false then
				v21()
			end

			ref9.current = isConnected
		end)
	end, { v28, v21, v33, v22 })

	local function fn2(): boolean
		if not (ref3.current and ref4.current) then
			return false
		end

		v24()
		local current = ref4.current
		local joined = { placeId = param, universeId = 0, width = 0, height = 0 }

		local v36 = if v7 then tostring(v7) else nil
		joined.universeId = v36
		joined.width = current.AbsoluteSize.X
		joined.height = current.AbsoluteSize.Y

		if param3 then
			joined = module2.Dictionary.join(joined, param3)
		end

		v32()

		ref11.current += 1
		local current2 = ref11.current
		setState(true)
		ref10.current = task.spawn(function()
			local v38 = ref3.current:ConnectAsync("", joined)

			if ref11.current ~= current2 then
				return
			end

			ref10.current = nil

			if v38 then
				setState(false)

				if fFlagLuaAppStratusBugReportAfterConnect then
					setState2(true)
				end

				if fFlagUseUIOverlayForCloudPlay then
					v19.current = os.clock()
				end

				v35()
			else
				setState(false)

				if fFlagUseUIOverlayForCloudPlay then
					task.defer(function()
						module6.markUnsuccessfulJoin("cloud")

						v33()
					end)
					return
				end

				local function launchFallback()
					local joined2 = { placeId = tonumber(param), referralPage = param2 }

					if param3 then
						joined2 = module2.Dictionary.join(joined2, param3)
					end

					experienceService:LaunchExperience(joined2, param2)

					if module8 and engineFeature2 or engineFeature then
						GuiService:BroadcastNotification(
							HttpService:JSONEncode({ inGameStreaming = false }),
							notificationType.GAME_STREAMING_STATUS_CHANGED
						)
					end

					v21()
				end

				task.defer(launchFallback)
			end
		end)

		return true
	end

	local v38 = module4.useCallback(fn2, {
		v24,
		v32,
		v21,
		v35,
		param,
		if fFlagLuaAppStratusPassUniverseId then v7 else nil,
		param2,
		param3,
		v33
	})

	local useCallback2 = module4.useCallback
	local function fn3()
		if engineFeature then
			fn()
		end

		v29()
		v31()

		if fFlagUseUIOverlayForCloudPlay then
			v28()
		end

		v32()

		if ref3.current then
			ref3.current:Disconnect()
		end

		GuiService:BroadcastNotification(
			HttpService:JSONEncode({ hidden = false }),
			notificationType.SET_STATUS_BAR_STYLE
		)

		RunService:Set3dRenderingEnabled(true)

		if module8 and engineFeature2 or engineFeature then
			GuiService:BroadcastNotification(
				HttpService:JSONEncode({ inGameStreaming = false }),
				notificationType.GAME_STREAMING_STATUS_CHANGED
			)
		end

		if not fFlagUseUIOverlayForCloudPlay then
			v28()
		end

		v23()

		if fFlagLuaAppWireAudioDeviceInputOnRequest then
			v26()
			v25()
		end

		if fFlagLuaAppVideoServerDisplayWakeLock and ref16.current then
			ref16.current:Destroy()
			ref16.current = nil
		end

		v11:cancelPlayback("VideoServerStream", "VideoServerStream finished")
	end

	local v40 = if engineFeature then fn else nil
	local v41 = if fFlagLuaAppWireAudioDeviceInputOnRequest then v26 else nil
	local v43 = useCallback2(fn3, {
		v40,
		v29,
		v31,
		v32,
		v28,
		v23,
		v41,
		if fFlagLuaAppWireAudioDeviceInputOnRequest then v25 else nil,
		v20,
		v11
	})

	module4.useEffect(function()
		if not state then
			return
		end

		local v44 = 0
		local heartbeatConnection = RunService.Heartbeat:Connect(function(dt)
			v44 = (v44 + dt * 180) % 360
			v10(v44)
		end)
		return function()
			heartbeatConnection:Disconnect()
		end
	end, { state })

	local useEffect = module4.useEffect
	local function fn4()
		if fFlagLuaAppVideoServerDisplayWakeLock then
			ref16.current = DeviceDisplayService:AcquireWakeLock("VideoServer")
		end

		enableAudioPlaybackInApp()
		v11:forcePlayback("VideoServerStream", "VideoServerStream started")
		GuiService:BroadcastNotification(
			HttpService:JSONEncode({ hidden = true }),
			notificationType.SET_STATUS_BAR_STYLE
		)

		RunService:Set3dRenderingEnabled(false)
		v30()

		if fFlagLuaAppWireAudioDeviceInputOnRequest then
			v27()
		end

		if module8 and engineFeature2 then
			GuiService:BroadcastNotification(
				HttpService:JSONEncode({ inGameStreaming = true }),
				notificationType.GAME_STREAMING_STATUS_CHANGED
			)

			if not v38() then
				v31()
				ref12.current = task.defer(function()
					ref12.current = nil
					v38()
				end)
			end
		elseif engineFeature then
			local function connectWhenReady()
				if not v38() then
					v31()
					ref12.current = task.defer(function()
						ref12.current = nil
						v38()
					end)
				end
			end

			fn()
			ref15.current = VideoService.GameStreamingResolutionReady:Connect(function()
				fn()

				if not v38() then
					v31()
					ref12.current = task.defer(function()
						ref12.current = nil
						v38()
					end)
				end
			end)
			GuiService:BroadcastNotification(
				HttpService:JSONEncode({ inGameStreaming = true }),
				notificationType.GAME_STREAMING_STATUS_CHANGED
			)
		elseif not v38() then
			v31()
			ref12.current = task.defer(function()
				ref12.current = nil
				v38()
			end)
		end

		return v43
	end

	local v45 = if engineFeature then fn else nil
	useEffect(fn4, {
		v30,
		v38,
		v45,
		v31,
		v43,
		if fFlagLuaAppWireAudioDeviceInputOnRequest then v27 else nil,
		v20,
		v11
	})

	local v47 = useFrameRefPassthrough(ref, ref2)

	if fFlagUseUIOverlayForCloudPlay then
		module4.useEffect(function()
			local current = ref3.current
			local v48

			if current then
				v48 = module13(current, function()
					return v22
				end, v33, getTelemetryContext)

				v18.current = v48
			else
				v48 = nil
			end

			return function()
				v18.current = nil

				if v48 then
					v48()
				end
			end
		end, { v33, v22 })
	end

	local createElement = module3.createElement
	local v49 = {
		DisplayOrder = 200,
		IgnoreGuiInset = true,
		ScreenInsets = Enum.ScreenInsets.None,
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	}

	local createElement2 = module3.createElement
	local v52 = {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BorderSizePixel = 0,
		ref = v47
	}

	local v53 = {
		RealtimeMedia = module3.createElement("RealtimeMedia", {
			ForwardInput = true,
			ref = ref3
		}),
		VideoDisplay = module3.createElement("VideoDisplay", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 2,
			ref = ref4
		}),
		AudioDeviceOutput = module3.createElement("AudioDeviceOutput", { ref = ref5 }),
		InputBlocker = module3.createElement("ImageButton", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 3,
			AutoButtonColor = false,
			Modal = not module9,
			ref = ref2
		}),
		LoadingSpinner = state and module3.createElement("ImageLabel", {
			Image = "rbxasset://textures/ui/LoadingScreen/LoadingSpinner.png",
			Size = UDim2.fromOffset(48, 48),
			Position = UDim2.fromScale(0.5, 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 4,
			Rotation = v9
		}) or nil,
		BugReport = 0
	}

	if not fFlagLuaAppStratusBugReportAfterConnect then
		state2 = fFlagInternalOnlyStratusBugReportEnabled
	end

	v53.BugReport = state2 and module3.createElement(module11) or nil
	local element = createElement("ScreenGui", v49, {
		VideoServerScreenView = createElement2("Frame", v52, v53)
	})

	if fFlagUseUIOverlayForCloudPlay then
		return module3.createElement(module4.Fragment, {}, {
			VideoServerScreen = element,
			OverlayScreen = module3.createElement(DeviceOverlayScreen)
		})
	end

	return element
end

return VideoServerScreenContainer
