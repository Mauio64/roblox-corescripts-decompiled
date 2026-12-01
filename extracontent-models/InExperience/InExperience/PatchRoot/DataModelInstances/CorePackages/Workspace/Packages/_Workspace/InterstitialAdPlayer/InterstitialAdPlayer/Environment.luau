local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local parent = InterstitialAdPlayer.Parent

local VideoPlayer = require(parent.VideoPlayer)
local Http = require(parent.Http)
require(parent.React)
local UniversalAppPolicy = require(parent.UniversalAppPolicy)

local AbuseReport = require(InterstitialAdPlayer.AbuseReport)
local MeasurementTelemetry = require(InterstitialAdPlayer.MeasurementTelemetry)
require(InterstitialAdPlayer.types)

local defineFastString = game:DefineFastString("LuaAppInterstitialAdLearnMoreUrl", "")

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

		return {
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
				local v4 = readAppPolicy(MemStorageService, HttpService, p2)

				if v4 ~= nil and not UniversalAppPolicy.AppFeaturePolicies(v4).getShowIllegalContentReportingUI() then
					return nil
				end

				local formatted = `{Http.Url.CREATOR_HUB_URL}store/asset/{p}`
				return `{Http.Url.BASE_URL}illegal-content-reporting?contentURL={HttpService:UrlEncode(formatted)}`
			end,
			nowMs = nowMs,
			sink = MeasurementTelemetry.createSink(TelemetryService, nowMs),
			VideoDisplay = VideoPlayer.VideoDisplay
		}
	end
}
