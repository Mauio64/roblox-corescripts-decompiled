local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
local ContentProvider = game:GetService("ContentProvider")

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local CreatorCredit = require(parent.DataHydration.CreatorCredit)
local React = require(parent.React)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local WebViewUtils = require(parent.WebViewUtils)
local openWebViewSession = WebViewUtils.openWebViewSession
local useOpenWebView = WebViewUtils.useOpenWebView

local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local SharedFlags = require(parent.SharedFlags)
local FFlagAppNavMyStatsTab = SharedFlags.FFlagAppNavMyStatsTab
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

local function getPurchaseRobuxContext(p) -- 1 equivalent call inferred from this helper
	if p == nil then
		return "build-uapp"
	end

	return `build-uapp-{string.gsub(string.lower(p.context), "[^%w]+", "-")}`
end

local function getPurchaseRobuxUrl(p)
	local v = string.gsub(ContentProvider.BaseUrl:lower(), "/m.", "/www.")
	return `{string.gsub(v, "http:", "https:")}upgrades/robux?ctx={not FFlagBuildExperienceAdsAndRobuxTelemetry and "build-uapp" or getPurchaseRobuxContext(p)}` -- inferred equivalent call
end

local function getCachedRobuxBalance() -- 1 equivalent call inferred from this helper
	local data = CreatorCredit.getCreatorCreditStore(false).getQuotaSummarySignals().data(false)
	return if data ~= nil then data.robuxBalance else nil
end

local function reportBuyRobuxReturn(current)
	local v = {
		buyRobuxAttemptId = current.attempt.id,
		context = current.attempt.context,
		isInExperience = game.GameId == 0 and "false" or "true",
		durationMs = tostring((math.max(0, DateTime.now().UnixTimestampMillis - current.openedAtMillis)))
	}

	local balanceBefore = current.balanceBefore

	if balanceBefore ~= nil then
		v.balanceBefore = tostring(balanceBefore)
	end

	local granularity = current.attempt.granularity or {}
	CreatorCredit.getCreatorCreditStore(false).refreshQuotaSummary():andThen(function(p)
		local robuxBalance

		if p ~= nil then
			robuxBalance = p.robuxBalance
		end

		if robuxBalance == nil then
			v.refreshFailed = "true"
		else
			v.balanceAfter = tostring(robuxBalance)

			if balanceBefore ~= nil then
				v.purchaseDetected = balanceBefore < robuxBalance and "true" or "false"
			end
		end

		sendBuildExperienceEvent("BUY_ROBUX_RETURN", granularity, v)
	end, function()
		v.refreshFailed = "true"
		sendBuildExperienceEvent("BUY_ROBUX_RETURN", granularity, v)
	end)
end

local function useOpenBuyRobuxWebView(callback, p)
	local title = useLocalization({
		title = LocalizationStrings.CREATOR_CREDIT_BUY_ROBUX_SHEET_TITLE
	}).title
	local v = useOpenWebView()
	local ref = React.useRef(false)
	local ref2

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		ref2 = React.useRef(nil)
	else
		ref2 = nil
	end

	local ref3

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		ref3 = React.useRef(nil)
	else
		ref3 = nil
	end

	local v2 = React.useCallback(function()
		if not ref.current then
			return
		end

		ref.current = false

		if callback then
			callback()
		end
	end, { callback })
	local v3

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		v3 = React.useCallback(function()
			if ref3 ~= nil then
				ref3.current = nil
			end

			local current

			if ref2 ~= nil then
				current = ref2.current
			end

			if ref2 ~= nil and current ~= nil then
				ref2.current = nil
				reportBuyRobuxReturn(current)
			end

			if FFlagAppNavMyStatsTab then
				v2()
			end
		end, { v2 })
	else
		v3 = nil
	end

	React.useEffect(function()
		if callback == nil then
			return function() end
		end

		local onUnhideConnection = (p or AppLifecycleObserverService).OnUnhide:Connect(v2)
		return function()
			ref.current = false
			onUnhideConnection:Disconnect()
		end
	end, { p, v2, callback })

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		React.useEffect(function()
			return function()
				if ref2 ~= nil then
					ref2.current = nil
				end

				if ref3 ~= nil and ref3.current ~= nil then
					ref3.current()
					ref3.current = nil
				end
			end
		end, {})
	end

	return React.useCallback(function(attempt)
		ref.current = callback ~= nil
		local purchaseRobuxUrl = getPurchaseRobuxUrl(attempt)

		if ref2 ~= nil and ref3 ~= nil then
			ref2.current = nil

			if ref3.current ~= nil then
				ref3.current()
				ref3.current = nil
			end

			if attempt ~= nil then
				ref2.current = {
					attempt = attempt,
					openedAtMillis = DateTime.now().UnixTimestampMillis,
					balanceBefore = getCachedRobuxBalance() -- inferred equivalent call
				}

				local _, current = openWebViewSession(purchaseRobuxUrl, title, v3)
				ref3.current = current
				return
			end
		end

		local v4

		if callback ~= nil then
			v4 = v2
		end

		v(purchaseRobuxUrl, title, v4)
	end, { v2, callback, v, title, v3 })
end

return useOpenBuyRobuxWebView
