local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local parent = ServerTriggeredModals.Parent

local React = require(parent.React)
local AppNavBar = require(parent.AppNavBar)
local Foundation = require(parent.Foundation)
local CentralOverlay = require(parent.CentralOverlay)
local RobloxAppEnums = require(parent.RobloxAppEnums)
local LocalUserIdStore = require(parent.LocalUserIdStore)
local localUserIdStore = LocalUserIdStore.LocalUserIdStore
local SignalsReact = require(parent.SignalsReact)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local SharedFlags = require(parent.SharedFlags)

local FFlagPushNotificationsUpsellPassClientAttributesToPrompts = SharedFlags.FFlagPushNotificationsUpsellPassClientAttributesToPrompts
local RoactUtils = require(parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local RoactUtils2 = require(parent.RoactUtils)
local useStore = RoactUtils2.Hooks.RoactRodux.useStore

local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local View = Foundation.View

local Logger = require(ServerTriggeredModals.Logger)
local reportPromptImpression = require(ServerTriggeredModals.reportPromptImpression)
local logPromptModalSkipped = require(ServerTriggeredModals.logPromptModalSkipped)
local ServerTriggeredModalImpressions = require(parent.ServerTriggeredModalImpressions)
local sendModalImpressionEvent = ServerTriggeredModalImpressions.sendModalImpressionEvent
local fetchPrompts = require(ServerTriggeredModals.SduiV2.fetchPrompts)
local PromptsEntryPoint = require(ServerTriggeredModals.SduiV2.PromptsEntryPoint)
local PromptStyle = require(ServerTriggeredModals.SduiV2.PromptStyle)
local usePromptEntries = require(ServerTriggeredModals.SduiV2.usePromptEntries)
local useModalSignalStore = require(ServerTriggeredModals.SignalStores.useModalSignalStore)
local FFlagPromptsActionEventLogging = require(ServerTriggeredModals.Flags.FFlagPromptsActionEventLogging)
local FFlagPromptsModalSkipTelemetry = require(ServerTriggeredModals.Flags.FFlagPromptsModalSkipTelemetry)
local FFlagPlusUpsellSheetHomePrompt = require(ServerTriggeredModals.Flags.FFlagPlusUpsellSheetHomePrompt)
local PlusUpsellSheetPrompt

if FFlagPlusUpsellSheetHomePrompt then
	PlusUpsellSheetPrompt = require(script.Parent.Parent.PlusUpsellSheetPrompt)
else
	PlusUpsellSheetPrompt = nil
end

local getEntryPointSurfaceConfig = require(script.Parent.getEntryPointSurfaceConfig)
local getHomepagePromptsClientAttributes = require(script.Parent.Parent.getHomepagePromptsClientAttributes)
local CoachmarkRenderer = require(script.Parent.CoachmarkRenderer)
local SurfaceBanner = require(script.Parent.SurfaceBanner)

local FFlagSduiAllowNoConfigsBuilt = SharedFlags.FFlagSduiAllowNoConfigsBuilt
local FFlagPromptsImpressionUsesTitle = SharedFlags.FFlagPromptsImpressionUsesTitle
local FFlagPromptsHandlerCoachmarkEnabled = SharedFlags.FFlagPromptsHandlerCoachmarkEnabled
local FFlagEdpGameLeavePromptsHandlerEnabled = SharedFlags.FFlagEdpGameLeavePromptsHandlerEnabled
local FFlagEdpOpenPromptsHandlerEnabled = SharedFlags.FFlagEdpOpenPromptsHandlerEnabled
local FFlagNotificationStreamPromptsHandlerEnabled = SharedFlags.FFlagNotificationStreamPromptsHandlerEnabled
local FFlagSduiSystemBannerComponent = SharedFlags.FFlagSduiSystemBannerComponent
local FFlagSduiSurfaceBannerScrollAwaySticky = SharedFlags.FFlagSduiSurfaceBannerScrollAwaySticky
local FFlagSduiSurfaceBannerAlwaysMounted = SharedFlags.FFlagSduiSurfaceBannerAlwaysMounted
local FFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local FFlagSduiDismissPromptAction = SharedFlags.FFlagSduiDismissPromptAction
local FFlagHomepagePromptsPaddingFix = SharedFlags.FFlagHomepagePromptsPaddingFix
local FFlagPromptsEdpOpenReplaceOnFetch = SharedFlags.FFlagPromptsEdpOpenReplaceOnFetch
local FFlagPromptsHandlerFetchOncePerSession = SharedFlags.FFlagPromptsHandlerFetchOncePerSession
local FIntPromptsHandlerSessionTimeoutMs = SharedFlags.FIntPromptsHandlerSessionTimeoutMs
local FFlagChatPushUpsellPromptsEnabled = SharedFlags.FFlagChatPushUpsellPromptsEnabled

local v = {}

local currentUserIds = {}

local function parsePromptStyles(fStringHomePromptsHandlerPromptStyles: string)
	local result = {}

	for k in string.gmatch(fStringHomePromptsHandlerPromptStyles, "[^,%s]+") do
		table.insert(result, k)
	end

	return if #result ~= 0 then result else nil
end

local function claimAppSessionRequest(entryPoint, configKey: string): boolean -- 2 equivalent calls inferred from this helper
	if not FFlagChatPushUpsellPromptsEnabled or entryPoint ~= PromptsEntryPoint.ChatLandingOpen then
		return true
	end

	local currentUserId = localUserIdStore.getCurrentUserId(false)

	if currentUserIds[configKey] == currentUserId then
		return false
	end

	currentUserIds[configKey] = currentUserId
	return true
end

local function forwardsClientAttributes(entryPoint) -- 1 equivalent call inferred from this helper
	if FFlagEdpGameLeavePromptsHandlerEnabled or FFlagEdpOpenPromptsHandlerEnabled then
		return true
	end

	return FFlagChatPushUpsellPromptsEnabled and entryPoint == PromptsEntryPoint.ChatLandingOpen
end

local function getHomepagePromptStyles(p)
	if p == PromptsEntryPoint.HomepageLaunch then
		return parsePromptStyles(SharedFlags.FStringHomePromptsHandlerPromptStyles)
	end

	return nil
end

local function PromptsHandler(props)
	local entryPoint = props.entryPoint

	local v2 = FFlagNotificationStreamPromptsHandlerEnabled and entryPoint == PromptsEntryPoint.NotificationStreamOpen
	local promptStyle = props.promptStyle

	local fFlagLuaAppEnableSduiHomePage = SharedFlags.FFlagHomePromptsHandlerRestrictPromptStyles
		and SharedFlags.FFlagLuaAppEnableSduiHomePage
	local v3 = useDispatch()
	local v4

	if FFlagSduiDismissPromptAction then
		v4 = useStore()
	else
		v4 = nil
	end

	local modalSignalStore = useModalSignalStore()
	local universeId

	if
		(FFlagEdpGameLeavePromptsHandlerEnabled or FFlagEdpOpenPromptsHandlerEnabled)
		and props.clientAttributes ~= nil
	then
		universeId = props.clientAttributes.universeId
	else
		universeId = nil
	end

	local replaceOnFetch

	if FFlagPromptsEdpOpenReplaceOnFetch then
		replaceOnFetch = props.replaceOnFetch
	else
		replaceOnFetch = nil
	end

	local v5

	if FFlagPushNotificationsUpsellPassClientAttributesToPrompts then
		v5 = getHomepagePromptsClientAttributes.use(entryPoint, props.clientAttributes)
	else
		v5 = nil
	end

	local surfaceConfig = React.useMemo(function()
		if FFlagEdpGameLeavePromptsHandlerEnabled or FFlagEdpOpenPromptsHandlerEnabled then
			return getEntryPointSurfaceConfig(entryPoint, universeId)
		end

		return getEntryPointSurfaceConfig(entryPoint)
	end, (FFlagEdpGameLeavePromptsHandlerEnabled or FFlagEdpOpenPromptsHandlerEnabled) and { entryPoint, universeId } or { entryPoint })

	local v6 = SignalsReact.useSignalState(modalSignalStore.getHasShownGetter(entryPoint))
	local v7 = SignalsReact.useSignalState(modalSignalStore.getMetadataGetter(entryPoint))

	local clientAttributes = React.useMemo(function()
		if v2 then
			return props.clientAttributes
		end

		if
			FFlagPushNotificationsUpsellPassClientAttributesToPrompts
			and entryPoint == PromptsEntryPoint.HomepageLaunch
			and (not (FFlagEdpGameLeavePromptsHandlerEnabled or FFlagEdpOpenPromptsHandlerEnabled) or props.clientAttributes == nil)
		then
			return v5
		end

		if forwardsClientAttributes(entryPoint) and props.clientAttributes ~= nil then -- inferred equivalent call
			return props.clientAttributes
		end

		if entryPoint == PromptsEntryPoint.HomepageLaunch then
			return getHomepagePromptsClientAttributes.get()
		end

		return nil
	end, { entryPoint, v5, props.clientAttributes, v2 })

	local useMemo = React.useMemo
	local function fn()
		local v8 = {
			entryPoint = entryPoint,
			surfaceKey = surfaceConfig.surfaceKey,
			configKey = surfaceConfig.configKey,
			clearOnEmptyResponse = true,
			allowNoConfigsBuilt = FFlagSduiAllowNoConfigsBuilt and true or nil,
			loadTimer = SduiLoadTimer.createLoadTimer(surfaceConfig.configKey),
			clientAttributes = clientAttributes,
			replaceOnFetch = 0,
			promptStyles = 0
		}
		local replaceOnFetch2

		if FFlagPromptsEdpOpenReplaceOnFetch then
			replaceOnFetch2 = replaceOnFetch
		end

		v8.replaceOnFetch = replaceOnFetch2
		local promptStyles

		if fFlagLuaAppEnableSduiHomePage and entryPoint == PromptsEntryPoint.HomepageLaunch then
			promptStyles = parsePromptStyles(SharedFlags.FStringHomePromptsHandlerPromptStyles)
		end

		v8.promptStyles = promptStyles
		return v8
	end

	local v8

	if FFlagPromptsEdpOpenReplaceOnFetch then
		v8 = replaceOnFetch
	end

	local v9 = useMemo(fn, {
		entryPoint,
		surfaceConfig,
		clientAttributes,
		fFlagLuaAppEnableSduiHomePage,
		v8
	})

	local ref = React.useRef(os.clock() + FIntPromptsHandlerSessionTimeoutMs / 1000)

	if FFlagPushNotificationsUpsellPassClientAttributesToPrompts then
		React.useEffect(function()
			local v10

			if entryPoint == PromptsEntryPoint.HomepageLaunch then
				v10 = not (FFlagEdpGameLeavePromptsHandlerEnabled or FFlagEdpOpenPromptsHandlerEnabled)
					or props.clientAttributes == nil
			else
				v10 = false
			end

			local sessionClientAttribute

			if v10 then
				sessionClientAttribute = getHomepagePromptsClientAttributes.sessionClientAttribute
			end

			if
				v10
				and clientAttributes == nil
				and (not FFlagPromptsHandlerFetchOncePerSession or sessionClientAttribute == nil)
			then
				return
			end

			if FFlagPromptsHandlerFetchOncePerSession and sessionClientAttribute ~= nil then
				local configKey = v9.configKey
				local v11

				if clientAttributes then
					v11 = clientAttributes[sessionClientAttribute]
				end

				if v11 == nil then
					if v[configKey] ~= nil then
						return
					end

					local thread = task.delay(math.max(0, ref.current - os.clock()), function()
						if v[configKey] == nil then
							v[configKey] = false
							fetchPrompts(v9, true)
						end
					end)
					return function()
						task.cancel(thread)
					end
				end

				if v[configKey] == false then
					v[configKey] = v11
					return
				end

				if v[configKey] == v11 then
					return
				end

				v[configKey] = v11
				fetchPrompts(v9, true)
			else
				if not claimAppSessionRequest(entryPoint, v9.configKey) then -- inferred equivalent call
					return
				end

				local v11

				if FFlagEdpOpenPromptsHandlerEnabled then
					v11 = v10 or entryPoint == PromptsEntryPoint.ExperienceDetailsPageOpen
				end

				if v2 or not FFlagEdpOpenPromptsHandlerEnabled and v10 or FFlagEdpOpenPromptsHandlerEnabled and v11 then
					fetchPrompts(v9, true)
				else
					fetchPrompts(v9)
				end
			end
		end, { entryPoint, v9, props.clientAttributes, clientAttributes, v2 })
	else
		local useEffect = React.useEffect
		local function fn2()
			if not claimAppSessionRequest(entryPoint, v9.configKey) then -- inferred equivalent call
				return
			end

			local v10

			if FFlagEdpOpenPromptsHandlerEnabled then
				v10 = entryPoint == PromptsEntryPoint.ExperienceDetailsPageOpen
			end

			if v2 or FFlagEdpOpenPromptsHandlerEnabled and v10 then
				fetchPrompts(v9, true)
			else
				fetchPrompts(v9)
			end
		end

		local v10

		if FFlagEdpOpenPromptsHandlerEnabled or FFlagChatPushUpsellPromptsEnabled then
			v10 = entryPoint
		end

		useEffect(fn2, { v9, v10, v2 })
	end

	local v10 = usePromptEntries(surfaceConfig.configKey, PromptStyle.Modal)
	local v11 = v10[1]
	local ref2

	if FFlagSduiDismissPromptAction then
		ref2 = React.useRef(nil)
	else
		ref2 = nil
	end

	local ref3

	if FFlagSduiDismissPromptAction then
		ref3 = React.useRef(nil)
	else
		ref3 = nil
	end

	local useEffect = React.useEffect
	local function fn2()
		if v6 then
			if FFlagPromptsModalSkipTelemetry then
				logPromptModalSkipped.logAll(logPromptModalSkipped.Reason.AlreadyShown, entryPoint, v10)
			end
		elseif v7 then
			if FFlagPromptsModalSkipTelemetry then
				logPromptModalSkipped.logAll(logPromptModalSkipped.Reason.LegacyMetadata, entryPoint, v10)
			end
		elseif
			v11 == nil
			or v11.config == nil
			or v11.identifier == nil
			or v11.robloxComponentType == nil
			or v11.title == nil
		then
			if FFlagPromptsModalSkipTelemetry and v11 ~= nil then
				logPromptModalSkipped.log(logPromptModalSkipped.Reason.IncompleteEntry, entryPoint, v11)
			end
		else
			modalSignalStore.setHasShown(entryPoint, true)

			if FFlagPromptsModalSkipTelemetry then
				logPromptModalSkipped.markShown(entryPoint, v11)
			end

			local sduiPromptModal = CentralOverlayType.SduiPromptModal
			local v12 = {
				configKey = surfaceConfig.configKey,
				appPage = surfaceConfig.appPage,
				modalId = v11.identifier,
				modalType = 0
			}
			local modalType

			if FFlagPromptsImpressionUsesTitle then
				modalType = v11.title
			else
				modalType = v11.robloxComponentType
			end

			v12.modalType = modalType
			v3(SetCentralOverlay(sduiPromptModal, v12))

			if FFlagSduiDismissPromptAction then
				ref2.current = v11.title
				ref3.current = v11.identifier
			end
		end
	end

	local v12

	if FFlagPromptsModalSkipTelemetry then
		v12 = v10
	end

	useEffect(fn2, { v6, v7, v3, modalSignalStore, v11, surfaceConfig, entryPoint, v12 })

	if FFlagSduiDismissPromptAction then
		React.useEffect(function()
			local current = ref2.current

			if current == nil then
				return
			end

			for _, v13 in v10 do
				if v13.title == current then
					return
				end
			end

			local current2 = ref3.current
			ref2.current = nil
			ref3.current = nil
			local centralOverlay = v4:getState().CentralOverlay

			if
				centralOverlay ~= nil
				and centralOverlay.OverlayType == CentralOverlayType.SduiPromptModal
				and centralOverlay.Arguments ~= nil
				and centralOverlay.Arguments.modalId == current2
			then
				v3(SetCentralOverlay())
			end
		end, { v10, v3, v4 })
	end

	if FFlagPlusUpsellSheetHomePrompt then
		PlusUpsellSheetPrompt.usePlusUpsellSheetPrompt({
			entryPoint = entryPoint,
			hasShownKey = entryPoint,
			modalSignalStore = modalSignalStore
		})
	end

	local v13 = promptStyle == PromptStyle.SurfaceBanner
	local v14 = usePromptEntries(surfaceConfig.configKey, PromptStyle.SurfaceBanner)
	local v15

	if v13 then
		v15 = v14[1]
	end

	local identifier

	if v15 then
		identifier = v15.identifier or nil
	else
		identifier = nil
	end

	local v16

	if v15 then
		if FFlagPromptsImpressionUsesTitle then
			v16 = v15.title
		else
			v16 = v15.robloxComponentType
		end
	else
		v16 = nil
	end

	local v17 = promptStyle == PromptStyle.InlineBanner
	local v18 = usePromptEntries(surfaceConfig.configKey, PromptStyle.InlineBanner)
	local v19

	if v17 then
		v19 = v18[1]
	end

	local identifier2

	if v19 then
		identifier2 = v19.identifier or nil
	else
		identifier2 = nil
	end

	local v20

	if v19 then
		if FFlagPromptsImpressionUsesTitle then
			v20 = v19.title
		else
			v20 = v19.robloxComponentType
		end
	else
		v20 = nil
	end

	React.useEffect(function()
		if identifier and v16 then
			reportPromptImpression(v16, identifier):catch(function()
				Logger:warning("Failed to report prompt impression")
			end)
			sendModalImpressionEvent(identifier, v16)
		end
	end, { identifier, v16 })

	React.useEffect(function()
		if identifier2 and v20 then
			reportPromptImpression(v20, identifier2):catch(function()
				Logger:warning("Failed to report prompt impression")
			end)
			sendModalImpressionEvent(identifier2, v20)
		end
	end, { identifier2, v20 })

	local v21 = false

	if FFlagPromptsHandlerCoachmarkEnabled then
		local v22 = usePromptEntries(surfaceConfig.configKey, PromptStyle.Coachmark)

		for _, v23 in v22 do
			if v23.config and v23.identifier and v23.title then
				v21 = true
				break
			end
		end
	end

	local v22 = FFlagSduiSurfaceBannerScrollAwaySticky and FFlagAppIaScrollAway and AppNavBar.getScrollAwayEnabled()
	local v23 = v15 ~= nil or FFlagSduiSurfaceBannerAlwaysMounted
	local v24 = nil

	if v13 then
		if FFlagSduiSystemBannerComponent and v23 and v22 then
			local createElement = React.createElement
			local identifier3

			if v15 then
				identifier3 = v15.identifier
			end

			v24 = createElement(SurfaceBanner, {
				identifier = identifier3,
				configKey = surfaceConfig.configKey,
				appPage = surfaceConfig.appPage,
				surfaceBannerContent = props.surfaceBannerContent
			})
		elseif FFlagSduiSystemBannerComponent and v23 then
			local createElement = React.createElement
			local v25 = { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 }

			local v26 = {
				Layout = React.createElement("UIListLayout", {
					FillDirection = Enum.FillDirection.Vertical,
					SortOrder = Enum.SortOrder.LayoutOrder
				}),
				SurfaceBanner = 0,
				ContentContainer = 0
			}
			local surfaceBanner

			if v15 then
				local createElement2 = React.createElement
				local v27 = {
					configKey = surfaceConfig.configKey,
					identifier = v15.identifier,
					appPage = surfaceConfig.appPage,
					additionalAnalyticsData = 0,
					shouldDisplayLoading = false,
					shouldDisplayError = false,
					LayoutOrder = 1
				}
				local additionalAnalyticsData

				if FFlagPromptsActionEventLogging then
					additionalAnalyticsData = { promptInstanceId = 0 }
					local promptInstanceId

					if v15.identifier then
						promptInstanceId = v15.identifier
					end

					additionalAnalyticsData.promptInstanceId = promptInstanceId
				end

				v27.additionalAnalyticsData = additionalAnalyticsData
				surfaceBanner = createElement2(SduiFeatureEntryPoint, v27)
			end

			v26.SurfaceBanner = surfaceBanner

			v26.ContentContainer = React.createElement(
				"Frame",
				{ LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1 },
				{
					UIFlexItem = React.createElement("UIFlexItem", {
						FlexMode = Enum.UIFlexMode.Fill
					}),
					Content = props.surfaceBannerContent
				}
			)
			v24 = createElement("Frame", v25, v26)
		else
			v24 = props.surfaceBannerContent
		end
	elseif v17 then
		if v19 then
			local createElement = React.createElement
			local v25 = {
				configKey = surfaceConfig.configKey,
				identifier = v19.identifier,
				appPage = surfaceConfig.appPage,
				additionalAnalyticsData = 0,
				shouldDisplayLoading = false,
				shouldDisplayError = false
			}
			local additionalAnalyticsData

			if FFlagPromptsActionEventLogging then
				additionalAnalyticsData = { promptInstanceId = 0 }
				local promptInstanceId

				if v19.identifier then
					promptInstanceId = v19.identifier
				end

				additionalAnalyticsData.promptInstanceId = promptInstanceId
			end

			v25.additionalAnalyticsData = additionalAnalyticsData
			v24 = createElement(SduiFeatureEntryPoint, v25)
		else
			v24 = props.inlineBannerFallback
		end
	end

	if (FFlagHomepagePromptsPaddingFix or v2) and v17 then
		local v25 = v14[1] ~= nil

		if v24 ~= nil then
			local v26 = v25 and props.topPadding ~= nil
			local v27 = props.bottomPadding ~= nil
			local createElement = React.createElement
			local v28 = {
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				padding = 0
			}
			local top

			if v26 then
				top = UDim.new(0, props.topPadding)
			end

			local bottom

			if v27 then
				bottom = UDim.new(0, props.bottomPadding)
			end

			v28.padding = { top = top, bottom = bottom }
			v24 = createElement(View, v28, { InlineBanner = v24 })
		elseif v25 and props.topPadding then
			v24 = React.createElement("Frame", {
				Size = UDim2.new(1, 0, 0, props.topPadding),
				BackgroundTransparency = 1
			})
		end
	end

	if FFlagPromptsHandlerCoachmarkEnabled and v21 then
		return React.createElement(React.Fragment, nil, {
			Slot = v24,
			Coachmarks = React.createElement(CoachmarkRenderer, {
				surfaceConfig = surfaceConfig,
				hasShownKey = entryPoint
			})
		})
	end

	return v24
end

local memo = React.memo(PromptsHandler)
function memo.resetFetchedSessionsForTests()
	table.clear(v)
	table.clear(currentUserIds)
end
return memo
