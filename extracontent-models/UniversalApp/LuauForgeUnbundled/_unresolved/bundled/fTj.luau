require("@luauforge/bundled/fTk")
local module = require("@luauforge/bundled/fTl")
local module2 = require("@luauforge/bundled/fTm")
local appPage = require("@luauforge/bundled/fTn").AppPage
local module3 = require("@luauforge/bundled/fTo")
local compositionTags = require("@luauforge/bundled/fTp").CompositionTags

local sduiPageEntryPoint = module3.SduiPageEntryPoint
local sduiSurfaceLoadTimeTracker = module3.SduiSurfaceLoadTimeTracker
local getSduiClientPageScope = module3.getSduiClientPageScope
local module4 = require("@luauforge/bundled/fTq")
local module5 = require("@luauforge/bundled/fTv")
local module6 = require("@luauforge/bundled/fTu")
local module7 = require("@luauforge/bundled/fTA")
local module8 = require("@luauforge/bundled/fTw")
local useSignalState = require("@luauforge/bundled/fTC").useSignalState
local module9 = require("@luauforge/bundled/fTD")
local module10 = require("@luauforge/bundled/fTE")

local fFlagAppIaHomeShowCampaignTab = require("@luauforge/bundled/fTi").FFlagAppIaHomeShowCampaignTab
local fFlagCampaignDeepLinkRefreshEligibility = require("@luauforge/bundled/fTi").FFlagCampaignDeepLinkRefreshEligibility

local function getFromPropsOrNavigationParams(p2, p3)
	return p2[p3] or p2.navigation and p2.navigation.getParam(p3)
end

local function createPageTimer(p2, p3)
	local loadTimerWithSurfaceLoadTime = sduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(p2, {
		eventName = module6.SurfaceLoadTimeEventName,
		metadata = { page = p3 }
	})

	loadTimerWithSurfaceLoadTime.start(p3)
	return loadTimerWithSurfaceLoadTime
end

local function CampaignContentEntryPoint(props)
	local screenSize = props.screenSize
	local v5 = module5(screenSize)
	local pageTimer = props.pageTimer or props.navigation and props.navigation.getParam("pageTimer")

	local v6 = module2.useMemo(function()
		return getSduiClientPageScope(v5)
	end, { v5 })
	local v7 = module2.useMemo(function()
		local v8 = pageTimer or createPageTimer(v5, "mount")
		v6.set(sduiSurfaceLoadTimeTracker.SURFACE_LOAD_TIME_PAGE_SCOPE_KEY, v8)
		return v8
	end, { v5, v6, pageTimer })

	module2.useEffect(function()
		module4(v7, screenSize)
	end, { screenSize, v7 })

	local v8 = module2.useCallback(function()
		return (module4(createPageTimer(v5, "refresh"), screenSize, true))
	end, { v5, screenSize })

	if fFlagAppIaHomeShowCampaignTab then
		module7(v8)
	end

	if fFlagCampaignDeepLinkRefreshEligibility then
		local v9 = useSignalState(module8.getRefetchRequest)

		local ref = module2.useRef(v9)
		module2.useEffect(function()
			if v9 ~= ref.current then
				ref.current = v9
				module.retryWithDelay(v8, module9, module10 / 1000):catch(function() end)
			end
		end, { v9, v8 })
	end

	return module2.createElement(sduiPageEntryPoint, {
		appPage = appPage.Campaign,
		configKey = v5,
		pageTimer = v7,
		refresh = v8,
		includeNavigationHeaderBar = false,
		contentTag = compositionTags.ContentRegion.Body,
		stickyContentTag = compositionTags.ContentRegion.Header,
		scrollPerformanceIntervalName = module6.ScrollPerformanceIntervalName,
		pageTopPadding = props.pageTopPadding,
		feedTopMargin = props.feedTopMargin,
		scrollAway = props.scrollAway
	})
end

return module2.memo(CampaignContentEntryPoint)
