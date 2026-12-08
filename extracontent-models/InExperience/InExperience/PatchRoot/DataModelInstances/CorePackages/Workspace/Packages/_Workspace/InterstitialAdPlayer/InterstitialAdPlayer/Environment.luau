local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local parent = InterstitialAdPlayer.Parent

local VideoPlayer = require(parent.VideoPlayer)
local Http = require(parent.Http)
require(parent.React)
local UniversalAppPolicy = require(parent.UniversalAppPolicy)

local AbuseReport = require(InterstitialAdPlayer.AbuseReport)
local FFlagLuaAppInterstitialAdEndCard = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdEndCard)
local MeasurementTelemetry = require(InterstitialAdPlayer.MeasurementTelemetry)
local PlusUpsell = require(InterstitialAdPlayer.PlusUpsell)
require(InterstitialAdPlayer.types)

local defineFastString = game:DefineFastString("LuaAppInterstitialAdLearnMoreUrl", "")

local FFlagLuaAppInterstitialAdPlusUpsell = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlusUpsell)

local v = Http.Url.APIS_URL .. "abuse-reporting/v1/abuse-report"
local v2 = {
	eventName = "InterstitialAdReportSentCounter",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 11, 17 },
	description = "\t\tCounts the interstitial ad's abuse reports the user submitted, so InterstitialAdReportFailedCounter gives a rate.\n\t"
}

local v3 = {
	eventName = "InterstitialAdReportFailedCounter",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 11, 19 },
	description = [[
		Counts the interstitial ad's abuse reports that could not be filed.
		Custom field "stage" is where it failed: user (not signed in), encode or http.
	]]
}

local v4 = {
	eventName = "InterstitialAdPlusUpsellCounter",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 12, 2 },
	description = [[
		Counts what the interstitial ad's Plus upsell did, so its chip and menu item can be told apart and given rates.
		Custom field "action": chip_shown (once per ad), chip_tapped, menu_tapped or subscribed.
		Custom field "source", with subscribed only: chip or menu, what the upsell the user subscribed in was opened from.
	]]
}

local v5 = {
	eventName = "InterstitialAdPlusUpsellUnexpectedCounter",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 12, 2 },
	description = [[
		Counts what the interstitial ad's Plus upsell did that the player doesn't expect.
		Custom field "outcome": open_failed (the upsell couldn't open) or the flow's complete reason when it isn't one the
		player handles (UpsellPurchaseFailed, which skipping the purchase result rules out, or a new reason).
	]]
}

local function readAppPolicy(MemStorageService, HttpService, p: number)
	local success, result = pcall(function()
		return MemStorageService:GetItem(`GUAC:{p}:app-policy`)
	end)

	if not success or result == nil or result == "" then
		return nil
	end

	local success2, result2 = pcall(HttpService.JSONDecode, HttpService, result)

	if success2 and typeof(result2) == "table" then
		return result2
	end

	return nil
end

local function plusUpsellDeps(HttpService, TelemetryService)
	local internalWrapper = Http.NetworkLayers.requestInternalWrapper(HttpService)
	return {
		request = function(p: string)
			local v6, v7 = internalWrapper(Http.Url.APIS_URL .. p, "GET"):await()
			return if v6 then v7 else nil
		end,
		openUpsell = function(p: number, callback)
			local RobloxSubscriptionPurchaseApp = require(parent.RobloxSubscriptionPurchaseApp)
			local robloxSubscriptionFlowCompleteReason = RobloxSubscriptionPurchaseApp.RobloxSubscriptionFlowCompleteReason
			local v6 = {
				[robloxSubscriptionFlowCompleteReason.UpsellPurchaseSucceeded] = "Succeeded",
				[robloxSubscriptionFlowCompleteReason.UpsellDismissed] = "Dismissed",
				[robloxSubscriptionFlowCompleteReason.UpsellPurchaseAttempted] = "Attempted"
			}

			return RobloxSubscriptionPurchaseApp.initiateRobloxSubscriptionPurchase(nil, {
				onFlowComplete = function(p2)
					callback(v6[p2] or tostring(p2))
				end
			}, p, RobloxSubscriptionPurchaseApp.SurfaceName.Unspecified, RobloxSubscriptionPurchaseApp.SurfaceContext.InGame, {
				skipWaitingForPurchaseResult = true
			})
		end,
		wait = function(duration: number)
			task.wait(duration)
		end,
		spawn = function(callback)
			task.spawn(callback)
		end,
		count = function(action, source)
			pcall(function()
				TelemetryService:LogCounter(v4, {
					customFields = { action = action, source = source }
				}, 1)
			end)
		end,
		countUnexpected = function(outcome: string)
			pcall(function()
				TelemetryService:LogCounter(v5, {
					customFields = { outcome = outcome }
				}, 1)
			end)
		end
	}
end

local function nowMs()
	return DateTime.now().UnixTimestampMillis
end

return {
	default = function()
		local BrowserService = game:GetService("BrowserService")
		local ContentProvider = game:GetService("ContentProvider")
		local GuiService = game:GetService("GuiService")
		local HttpService = game:GetService("HttpService")
		local LinkingService = game:GetService("LinkingService")
		local MemStorageService = game:GetService("MemStorageService")
		local RunService = game:GetService("RunService")
		local TelemetryService = game:GetService("TelemetryService")
		local UserInputService = game:GetService("UserInputService")
		local WebViewService = game:GetService("WebViewService")
		local internalWrapper = Http.NetworkLayers.requestInternalWrapper(HttpService)
		local engineFeature = game:GetEngineFeature("WebViewService")
		local v6

		if FFlagLuaAppInterstitialAdPlusUpsell then
			v6 = plusUpsellDeps(HttpService, TelemetryService)
		else
			v6 = nil
		end

		local v7 = {
			heartbeat = RunService.Heartbeat,
			inputBegan = UserInputService.InputBegan,
			isTypingText = function(): boolean
				return UserInputService:GetFocusedTextBox() ~= nil
			end,
			leaveRequested = GuiService.ShowLeaveConfirmation,
			openBrowser = function(url: string, callback)
				return pcall(function()
					if engineFeature then
						local onWindowClosedConnection = nil
						onWindowClosedConnection = WebViewService.OnWindowClosed:Connect(function()
							onWindowClosedConnection:Disconnect()
							WebViewService:CloseWindow()
							callback()
						end)
						WebViewService:OpenWindow(url, nil, true, nil, nil, true)
					else
						local browserWindowClosedConnection = nil
						browserWindowClosedConnection = BrowserService.BrowserWindowClosed:Connect(function()
							browserWindowClosedConnection:Disconnect()
							callback()
						end)
						BrowserService:SendCommand(HttpService:JSONEncode({
							command = "open",
							url = url,
							visible = true,
							isGenericWebview = true,
							showDomainAsTitle = true
						}))
					end
				end)
			end,
			closeBrowser = function()
				pcall(function()
					if engineFeature then
						WebViewService:CloseWindow()
					else
						BrowserService:CloseBrowserWindow()
					end
				end)
			end,
			openExternally = function(p: string)
				task.spawn(function()
					pcall(LinkingService.OpenUrl, LinkingService, p)
				end)
			end,
			learnMoreUrl = defineFastString,
			preloadFonts = function(p)
				ContentProvider:PreloadAsync(p)
			end,
			reportAd = function(p, p2: number, p3: string, p4: string): boolean
				TelemetryService:LogCounter(v2, {}, 1)
				local function failed(stage: string)
					TelemetryService:LogCounter(v3, {
						customFields = { stage = stage }
					}, 1)
				end

				if p2 <= 0 then
					failed("user")
					return false
				end

				local success, result = pcall(HttpService.JSONEncode, HttpService, AbuseReport.request(p, p2, p3, p4))

				if success then
					internalWrapper(v, "POST", { postBody = result }):catch(function()
						failed("http")
					end)
					return true
				end

				failed("encode")
				return false
			end,
			illegalContentReportingUrl = function(p: string, p2: number)
				local v7 = readAppPolicy(MemStorageService, HttpService, p2)

				if v7 ~= nil and not UniversalAppPolicy.AppFeaturePolicies(v7).getShowIllegalContentReportingUI() then
					return nil
				end

				local formatted = `{Http.Url.CREATOR_HUB_URL}store/asset/{p}`
				return `{Http.Url.BASE_URL}illegal-content-reporting?contentURL={HttpService:UrlEncode(formatted)}`
			end,
			nowMs = nowMs,
			offersPlusUpsell = FFlagLuaAppInterstitialAdPlusUpsell and function(p: number): boolean
				if p <= 0 then
					return false
				end

				local v7 = readAppPolicy(MemStorageService, HttpService, p)

				if v7 == nil or not UniversalAppPolicy.AppFeaturePolicies(v7).getDisableBlackbirdEntrypoints() then
					return PlusUpsell.isSubscriber(v6) == false
				end

				return false
			end or nil,
			openPlusUpsell = FFlagLuaAppInterstitialAdPlusUpsell and function(p: number, p2, p3)
				return PlusUpsell.open(v6, p, p2, p3)
			end or nil,
			countPlusUpsell = 0,
			gameName = 0,
			sink = 0,
			VideoDisplay = 0
		}
		local countPlusUpsell

		if FFlagLuaAppInterstitialAdPlusUpsell then
			countPlusUpsell = v6.count
		end

		v7.countPlusUpsell = countPlusUpsell

		v7.gameName = FFlagLuaAppInterstitialAdEndCard and function(p: number)
			local success, result = pcall(function()
				local MarketplaceService = game:GetService("MarketplaceService")
				return MarketplaceService:GetProductInfoAsync(p)
			end)

			if success and result and typeof(result.Name) == "string" and result.Name ~= "" then
				return result.Name
			end

			return nil
		end or nil

		v7.sink = MeasurementTelemetry.createSink(TelemetryService, nowMs)
		v7.VideoDisplay = VideoPlayer.VideoDisplay
		return v7
	end
}
