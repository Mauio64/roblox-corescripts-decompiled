local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/React")
local AppNavBar = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/AppNavBar")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/Foundation")
local CentralOverlay = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/CentralOverlay")
local RobloxAppEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/RobloxAppEnums")
local localUserIdStore = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/LocalUserIdStore").LocalUserIdStore
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/SignalsReact")
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/SduiSharedUtilities")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/SharedFlags")

local fFlagPushNotificationsUpsellPassClientAttributesToPrompts = SharedFlags.FFlagPushNotificationsUpsellPassClientAttributesToPrompts
local useDispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/RoactUtils").Hooks.RoactRodux.useDispatch
local useStore = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/RoactUtils").Hooks.RoactRodux.useStore

local centralOverlayType = RobloxAppEnums.CentralOverlayType
local setCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local sduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local sduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local view = Foundation.View

local Logger = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/Logger")
local reportPromptImpression = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/reportPromptImpression")
local logPromptModalSkipped = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/logPromptModalSkipped")
local sendModalImpressionEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/ServerTriggeredModalImpressions").sendModalImpressionEvent
local fetchPrompts = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/fetchPrompts")
local PromptsEntryPoint = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/PromptsEntryPoint")
local PromptStyle = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/PromptStyle")
local usePromptEntries = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/usePromptEntries")
local useModalSignalStore = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SignalStores/useModalSignalStore")
local FFlagPromptsActionEventLogging = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/Flags/FFlagPromptsActionEventLogging")
local FFlagPromptsModalSkipTelemetry = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/Flags/FFlagPromptsModalSkipTelemetry")
local FFlagPlusUpsellSheetHomePrompt = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/Flags/FFlagPlusUpsellSheetHomePrompt")

local v5 = if FFlagPlusUpsellSheetHomePrompt then require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/PlusUpsellSheetPrompt") else nil

local getEntryPointSurfaceConfig = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/PromptsHandler/getEntryPointSurfaceConfig")
local getHomepagePromptsClientAttributes = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/getHomepagePromptsClientAttributes")
local CoachmarkRenderer = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/PromptsHandler/CoachmarkRenderer")
local module23 = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/PromptsHandler/SurfaceBanner")

local fFlagSduiAllowNoConfigsBuilt = SharedFlags.FFlagSduiAllowNoConfigsBuilt
local fFlagPromptsImpressionUsesTitle = SharedFlags.FFlagPromptsImpressionUsesTitle
local fFlagPromptsHandlerCoachmarkEnabled = SharedFlags.FFlagPromptsHandlerCoachmarkEnabled
local fFlagEdpGameLeavePromptsHandlerEnabled = SharedFlags.FFlagEdpGameLeavePromptsHandlerEnabled
local fFlagEdpOpenPromptsHandlerEnabled = SharedFlags.FFlagEdpOpenPromptsHandlerEnabled
local fFlagNotificationStreamPromptsHandlerEnabled = SharedFlags.FFlagNotificationStreamPromptsHandlerEnabled
local fFlagSduiSystemBannerComponent = SharedFlags.FFlagSduiSystemBannerComponent
local fFlagSduiSurfaceBannerScrollAwaySticky = SharedFlags.FFlagSduiSurfaceBannerScrollAwaySticky
local fFlagSduiSurfaceBannerAlwaysMounted = SharedFlags.FFlagSduiSurfaceBannerAlwaysMounted
local fFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local fFlagSduiDismissPromptAction = SharedFlags.FFlagSduiDismissPromptAction
local fFlagHomepagePromptsPaddingFix = SharedFlags.FFlagHomepagePromptsPaddingFix
local fFlagPromptsEdpOpenReplaceOnFetch = SharedFlags.FFlagPromptsEdpOpenReplaceOnFetch
local fFlagPromptsHandlerFetchOncePerSession = SharedFlags.FFlagPromptsHandlerFetchOncePerSession
local fIntPromptsHandlerSessionTimeoutMs = SharedFlags.FIntPromptsHandlerSessionTimeoutMs
local fFlagChatPushUpsellPromptsEnabled = SharedFlags.FFlagChatPushUpsellPromptsEnabled

local v6 = {}

local currentUserIds = {}

local function parsePromptStyles(fStringHomePromptsHandlerPromptStyles)
	local result = {}

	for k in string.gmatch(fStringHomePromptsHandlerPromptStyles, "[^,%s]+") do
		table.insert(result, k)
	end

	if #result == 0 then
		return nil
	end

	return result
end

local function claimAppSessionRequest(p2, p3): boolean
	if not fFlagChatPushUpsellPromptsEnabled or p2 ~= PromptsEntryPoint.ChatLandingOpen then
		return true
	end

	local currentUserId = localUserIdStore.getCurrentUserId(false)

	if currentUserIds[p3] == currentUserId then
		return false
	end

	currentUserIds[p3] = currentUserId
	return true
end

local function forwardsClientAttributes(p2)
	if fFlagEdpGameLeavePromptsHandlerEnabled or fFlagEdpOpenPromptsHandlerEnabled then
		return true
	end

	return fFlagChatPushUpsellPromptsEnabled and p2 == PromptsEntryPoint.ChatLandingOpen
end

local function getHomepagePromptStyles(p2)
	if p2 == PromptsEntryPoint.HomepageLaunch then
		return parsePromptStyles(SharedFlags.FStringHomePromptsHandlerPromptStyles)
	end

	return nil
end

local function PromptsHandler(props)
	local entryPoint = props.entryPoint

	local v7 = fFlagNotificationStreamPromptsHandlerEnabled
		and entryPoint == PromptsEntryPoint.NotificationStreamOpen
	local promptStyle = props.promptStyle

	local fFlagLuaAppEnableSduiHomePage = SharedFlags.FFlagHomePromptsHandlerRestrictPromptStyles
		and SharedFlags.FFlagLuaAppEnableSduiHomePage
	local v8 = useDispatch()
	local v9 = if fFlagSduiDismissPromptAction then useStore() else nil
	local v10 = useModalSignalStore()
	local universeId

	if
		(fFlagEdpGameLeavePromptsHandlerEnabled or fFlagEdpOpenPromptsHandlerEnabled)
		and props.clientAttributes ~= nil
	then
		universeId = props.clientAttributes.universeId
	else
		universeId = nil
	end

	local replaceOnFetch = if fFlagPromptsEdpOpenReplaceOnFetch then props.replaceOnFetch else nil
	local v11

	if fFlagPushNotificationsUpsellPassClientAttributesToPrompts then
		v11 = getHomepagePromptsClientAttributes.use(entryPoint, props.clientAttributes)
	else
		v11 = nil
	end

	local v12 = React.useMemo(function()
		if fFlagEdpGameLeavePromptsHandlerEnabled or fFlagEdpOpenPromptsHandlerEnabled then
			return getEntryPointSurfaceConfig(entryPoint, universeId)
		end

		return getEntryPointSurfaceConfig(entryPoint)
	end, (fFlagEdpGameLeavePromptsHandlerEnabled or fFlagEdpOpenPromptsHandlerEnabled) and {
		entryPoint,
		universeId
	} or { entryPoint })

	local v13 = SignalsReact.useSignalState(v10.getHasShownGetter(entryPoint))
	local v14 = SignalsReact.useSignalState(v10.getMetadataGetter(entryPoint))

	local v15 = React.useMemo(function()
		if v7 then
			return props.clientAttributes
		end

		if
			fFlagPushNotificationsUpsellPassClientAttributesToPrompts
			and entryPoint == PromptsEntryPoint.HomepageLaunch
			and (not (fFlagEdpGameLeavePromptsHandlerEnabled or fFlagEdpOpenPromptsHandlerEnabled) or props.clientAttributes == nil)
		then
			return v11
		end

		if
			(fFlagEdpGameLeavePromptsHandlerEnabled or fFlagEdpOpenPromptsHandlerEnabled or fFlagChatPushUpsellPromptsEnabled and entryPoint == PromptsEntryPoint.ChatLandingOpen)
			and props.clientAttributes ~= nil
		then
			return props.clientAttributes
		end

		if entryPoint == PromptsEntryPoint.HomepageLaunch then
			return getHomepagePromptsClientAttributes.get()
		end

		return nil
	end, { entryPoint, v11, props.clientAttributes, v7 })

	local function fn()
		local v16 = {
			entryPoint = entryPoint,
			surfaceKey = v12.surfaceKey,
			configKey = v12.configKey,
			clearOnEmptyResponse = true,
			allowNoConfigsBuilt = fFlagSduiAllowNoConfigsBuilt and true or nil,
			loadTimer = sduiLoadTimer.createLoadTimer(v12.configKey),
			clientAttributes = v15,
			replaceOnFetch = if fFlagPromptsEdpOpenReplaceOnFetch then replaceOnFetch else nil,
			promptStyles = 0
		}
		local v18 = if fFlagLuaAppEnableSduiHomePage and entryPoint == PromptsEntryPoint.HomepageLaunch then parsePromptStyles(SharedFlags.FStringHomePromptsHandlerPromptStyles) else nil

		v16.promptStyles = v18
		return v16
	end

	local v18 = React.useMemo(fn, {
		entryPoint,
		v12,
		v15,
		fFlagLuaAppEnableSduiHomePage,
		if fFlagPromptsEdpOpenReplaceOnFetch then replaceOnFetch else nil
	})

	local ref = React.useRef(os.clock() + fIntPromptsHandlerSessionTimeoutMs / 1000)

	if fFlagPushNotificationsUpsellPassClientAttributesToPrompts then
		React.useEffect(function()
			local v19

			if entryPoint == PromptsEntryPoint.HomepageLaunch then
				v19 = not (fFlagEdpGameLeavePromptsHandlerEnabled or fFlagEdpOpenPromptsHandlerEnabled)
					or props.clientAttributes == nil
			else
				v19 = false
			end

			local sessionClientAttribute = if v19 then getHomepagePromptsClientAttributes.sessionClientAttribute else nil

			if
				v19
				and v15 == nil
				and (not fFlagPromptsHandlerFetchOncePerSession or sessionClientAttribute == nil)
			then
				return
			end

			if fFlagPromptsHandlerFetchOncePerSession and sessionClientAttribute ~= nil then
				local configKey = v18.configKey

				local v20 = if v15 then v15[sessionClientAttribute] else nil

				if v20 == nil then
					if v6[configKey] ~= nil then
						return
					end

					local thread = task.delay(math.max(0, ref.current - os.clock()), function()
						if v6[configKey] == nil then
							v6[configKey] = false
							fetchPrompts(v18, true)
						end
					end)
					return function()
						task.cancel(thread)
					end
				end

				if v6[configKey] == false then
					v6[configKey] = v20
					return
				end

				if v6[configKey] == v20 then
					return
				end

				v6[configKey] = v20
				fetchPrompts(v18, true)
			else
				local configKey = v18.configKey
				local v21

				if fFlagChatPushUpsellPromptsEnabled and entryPoint == PromptsEntryPoint.ChatLandingOpen then
					local currentUserId = localUserIdStore.getCurrentUserId(false)

					if currentUserIds[configKey] == currentUserId then
						v21 = false
					else
						currentUserIds[configKey] = currentUserId
						v21 = true
					end
				else
					v21 = true
				end

				if not v21 then
					return
				end

				local v22

				if fFlagEdpOpenPromptsHandlerEnabled then
					v22 = v19 or entryPoint == PromptsEntryPoint.ExperienceDetailsPageOpen
				end

				if
					v7
					or not fFlagEdpOpenPromptsHandlerEnabled and v19
					or fFlagEdpOpenPromptsHandlerEnabled and v22
				then
					fetchPrompts(v18, true)
				else
					fetchPrompts(v18)
				end
			end
		end, { entryPoint, v18, props.clientAttributes, v15, v7 })
	else
		local function fn2()
			local configKey = v18.configKey
			local v20

			if fFlagChatPushUpsellPromptsEnabled and entryPoint == PromptsEntryPoint.ChatLandingOpen then
				local currentUserId = localUserIdStore.getCurrentUserId(false)

				if currentUserIds[configKey] == currentUserId then
					v20 = false
				else
					currentUserIds[configKey] = currentUserId
					v20 = true
				end
			else
				v20 = true
			end

			if not v20 then
				return
			end

			local v21

			if fFlagEdpOpenPromptsHandlerEnabled then
				v21 = entryPoint == PromptsEntryPoint.ExperienceDetailsPageOpen
			end

			if v7 or fFlagEdpOpenPromptsHandlerEnabled and v21 then
				fetchPrompts(v18, true)
			else
				fetchPrompts(v18)
			end
		end

		local v20 = if fFlagEdpOpenPromptsHandlerEnabled or fFlagChatPushUpsellPromptsEnabled then entryPoint else nil
		React.useEffect(fn2, { v18, v20, v7 })
	end

	local v19 = usePromptEntries(v12.configKey, PromptStyle.Modal)
	local v20 = v19[1]

	local ref2 = if fFlagSduiDismissPromptAction then React.useRef(nil) else nil
	local ref3 = if fFlagSduiDismissPromptAction then React.useRef(nil) else nil

	local function fn2()
		if v13 then
			if FFlagPromptsModalSkipTelemetry then
				logPromptModalSkipped.logAll(logPromptModalSkipped.Reason.AlreadyShown, entryPoint, v19)
			end
		elseif v14 then
			if FFlagPromptsModalSkipTelemetry then
				logPromptModalSkipped.logAll(logPromptModalSkipped.Reason.LegacyMetadata, entryPoint, v19)
			end
		elseif
			v20 == nil
			or v20.config == nil
			or v20.identifier == nil
			or v20.robloxComponentType == nil
			or v20.title == nil
		then
			if FFlagPromptsModalSkipTelemetry and v20 ~= nil then
				logPromptModalSkipped.log(logPromptModalSkipped.Reason.IncompleteEntry, entryPoint, v20)
			end
		else
			v10.setHasShown(entryPoint, true)

			if FFlagPromptsModalSkipTelemetry then
				logPromptModalSkipped.markShown(entryPoint, v20)
			end

			local sduiPromptModal = centralOverlayType.SduiPromptModal
			local v23 = {
				configKey = v12.configKey,
				appPage = v12.appPage,
				modalId = v20.identifier,
				modalType = 0
			}

			local v24 = if fFlagPromptsImpressionUsesTitle then v20.title else v20.robloxComponentType
			v23.modalType = v24
			v8(setCentralOverlay(sduiPromptModal, v23))

			if fFlagSduiDismissPromptAction then
				ref2.current = v20.title
				ref3.current = v20.identifier
			end
		end
	end

	React.useEffect(fn2, {
		v13,
		v14,
		v8,
		v10,
		v20,
		v12,
		entryPoint,
		if FFlagPromptsModalSkipTelemetry then v19 else nil
	})

	if fFlagSduiDismissPromptAction then
		React.useEffect(function()
			local current = ref2.current

			if current == nil then
				return
			end

			for k, v23 in v19 do
				if v23.title == current then
					return
				end
			end

			local current2 = ref3.current
			ref2.current = nil
			ref3.current = nil
			local centralOverlay = v9:getState().CentralOverlay

			if
				centralOverlay ~= nil
				and centralOverlay.OverlayType == centralOverlayType.SduiPromptModal
				and centralOverlay.Arguments ~= nil
				and centralOverlay.Arguments.modalId == current2
			then
				v8(setCentralOverlay())
			end
		end, { v19, v8, v9 })
	end

	if FFlagPlusUpsellSheetHomePrompt then
		v5.usePlusUpsellSheetPrompt({
			entryPoint = entryPoint,
			hasShownKey = entryPoint,
			modalSignalStore = v10
		})
	end

	local v23 = promptStyle == PromptStyle.SurfaceBanner
	local v24 = usePromptEntries(v12.configKey, PromptStyle.SurfaceBanner)
	local v25 = if v23 then v24[1] else nil
	local identifier = if v25 then v25.identifier or nil else nil
	local v26

	if v25 then
		v26 = if fFlagPromptsImpressionUsesTitle then v25.title else v25.robloxComponentType
	else
		v26 = nil
	end

	local v27 = promptStyle == PromptStyle.InlineBanner
	local v28 = usePromptEntries(v12.configKey, PromptStyle.InlineBanner)
	local v29 = if v27 then v28[1] else nil
	local identifier2 = if v29 then v29.identifier or nil else nil
	local v30

	if v29 then
		v30 = if fFlagPromptsImpressionUsesTitle then v29.title else v29.robloxComponentType
	else
		v30 = nil
	end

	React.useEffect(function()
		if identifier and v26 then
			reportPromptImpression(v26, identifier):catch(function()
				Logger:warning("Failed to report prompt impression")
			end)
			sendModalImpressionEvent(identifier, v26)
		end
	end, { identifier, v26 })

	React.useEffect(function()
		if identifier2 and v30 then
			reportPromptImpression(v30, identifier2):catch(function()
				Logger:warning("Failed to report prompt impression")
			end)
			sendModalImpressionEvent(identifier2, v30)
		end
	end, { identifier2, v30 })

	local v31 = false

	if fFlagPromptsHandlerCoachmarkEnabled then
		local v32 = usePromptEntries(v12.configKey, PromptStyle.Coachmark)

		for k, v34 in v32 do
			if v34.config and v34.identifier and v34.title then
				v31 = true
				break
			end
		end
	end

	local v32 = fFlagSduiSurfaceBannerScrollAwaySticky
		and fFlagAppIaScrollAway
		and AppNavBar.getScrollAwayEnabled()
	local v33 = v25 ~= nil or fFlagSduiSurfaceBannerAlwaysMounted
	local v34 = nil

	if v23 then
		if fFlagSduiSystemBannerComponent and v33 and v32 then
			local createElement = React.createElement
			local v37 = if v25 then v25.identifier else nil
			v34 = createElement(module23, {
				identifier = v37,
				configKey = v12.configKey,
				appPage = v12.appPage,
				surfaceBannerContent = props.surfaceBannerContent
			})
		elseif fFlagSduiSystemBannerComponent and v33 then
			local createElement = React.createElement
			local v36 = { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 }

			local v37 = {
				Layout = React.createElement("UIListLayout", {
					FillDirection = Enum.FillDirection.Vertical,
					SortOrder = Enum.SortOrder.LayoutOrder
				}),
				SurfaceBanner = 0,
				ContentContainer = 0
			}
			local v38

			if v25 then
				local createElement2 = React.createElement
				local v40 = {
					configKey = v12.configKey,
					identifier = v25.identifier,
					appPage = v12.appPage,
					additionalAnalyticsData = 0,
					shouldDisplayLoading = false,
					shouldDisplayError = false,
					LayoutOrder = 1
				}
				local v41

				if FFlagPromptsActionEventLogging then
					v41 = { promptInstanceId = 0 }
					local v42 = if v25.identifier then v25.identifier else nil
					v41.promptInstanceId = v42
				end

				v40.additionalAnalyticsData = v41
				v38 = createElement2(sduiFeatureEntryPoint, v40)
			end

			v37.SurfaceBanner = v38

			v37.ContentContainer = React.createElement(
				"Frame",
				{
					LayoutOrder = 2,
					Size = UDim2.new(1, 0, 0, 0),
					BackgroundTransparency = 1
				},
				{
					UIFlexItem = React.createElement("UIFlexItem", {
						FlexMode = Enum.UIFlexMode.Fill
					}),
					Content = props.surfaceBannerContent
				}
			)
			v34 = createElement("Frame", v36, v37)
		else
			v34 = props.surfaceBannerContent
		end
	elseif v27 then
		if v29 then
			local createElement = React.createElement
			local v36 = {
				configKey = v12.configKey,
				identifier = v29.identifier,
				appPage = v12.appPage,
				additionalAnalyticsData = 0,
				shouldDisplayLoading = false,
				shouldDisplayError = false
			}
			local v37

			if FFlagPromptsActionEventLogging then
				v37 = { promptInstanceId = 0 }
				local v38 = if v29.identifier then v29.identifier else nil
				v37.promptInstanceId = v38
			end

			v36.additionalAnalyticsData = v37
			v34 = createElement(sduiFeatureEntryPoint, v36)
		else
			v34 = props.inlineBannerFallback
		end
	end

	if (fFlagHomepagePromptsPaddingFix or v7) and v27 then
		local v35 = v24[1] ~= nil

		if v34 ~= nil then
			local v36 = v35 and props.topPadding ~= nil
			local v37 = props.bottomPadding ~= nil
			local createElement = React.createElement
			local v39 = {
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				padding = 0
			}

			local v41 = if v36 then UDim.new(0, props.topPadding) else nil
			local v42 = if v37 then UDim.new(0, props.bottomPadding) else nil
			v39.padding = { top = v41, bottom = v42 }
			v34 = createElement(view, v39, { InlineBanner = v34 })
		elseif v35 and props.topPadding then
			v34 = React.createElement("Frame", {
				Size = UDim2.new(1, 0, 0, props.topPadding),
				BackgroundTransparency = 1
			})
		end
	end

	if fFlagPromptsHandlerCoachmarkEnabled and v31 then
		return React.createElement(React.Fragment, nil, {
			Slot = v34,
			Coachmarks = React.createElement(CoachmarkRenderer, {
				surfaceConfig = v12,
				hasShownKey = entryPoint
			})
		})
	end

	return v34
end

local memo = React.memo(PromptsHandler)
function memo.resetFetchedSessionsForTests()
	table.clear(v6)
	table.clear(currentUserIds)
end
return memo
