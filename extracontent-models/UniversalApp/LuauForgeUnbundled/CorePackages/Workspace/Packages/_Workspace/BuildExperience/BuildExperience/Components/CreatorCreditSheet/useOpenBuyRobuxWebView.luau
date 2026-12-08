local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
local ContentProvider = game:GetService("ContentProvider")

local CreatorCredit = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/CreatorCredit")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization").Hooks.useLocalization
local WebViewUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/WebViewUtils")
local openWebViewSession = WebViewUtils.openWebViewSession
local useOpenWebView = WebViewUtils.useOpenWebView

local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")
local fFlagAppNavMyStatsTab = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SharedFlags").FFlagAppNavMyStatsTab
local FFlagBuildExperienceAdsAndRobuxTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceAdsAndRobuxTelemetry")
local sendBuildExperienceEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/sendBuildExperienceEvent")

local function getPurchaseRobuxContext(p2)
	if p2 == nil then
		return "build-uapp"
	end

	return `build-uapp-{string.gsub(string.lower(p2.context), "[^%w]+", "-")}`
end

local function getPurchaseRobuxUrl(p2)
	local v5 = string.gsub(ContentProvider.BaseUrl:lower(), "/m.", "/www.")
	return `{string.gsub(v5, "http:", "https:")}upgrades/robux?ctx={not module5 and "build-uapp" or p2 == nil and "build-uapp" or `build-uapp-{string.gsub(string.lower(p2.context), "[^%w]+", "-")}`}`
end

local function getCachedRobuxBalance()
	local data = CreatorCredit.getCreatorCreditStore(false).getQuotaSummarySignals().data(false)

	if data == nil then
		return nil
	end

	return data.robuxBalance
end

local function reportBuyRobuxReturn(current)
	local v5 = {
		buyRobuxAttemptId = current.attempt.id,
		context = current.attempt.context,
		isInExperience = game.GameId == 0 and "false" or "true",
		durationMs = tostring((math.max(0, DateTime.now().UnixTimestampMillis - current.openedAtMillis)))
	}

	local balanceBefore = current.balanceBefore

	if balanceBefore ~= nil then
		v5.balanceBefore = tostring(balanceBefore)
	end

	local granularity = current.attempt.granularity or {}
	CreatorCredit.getCreatorCreditStore(false).refreshQuotaSummary():andThen(function(p2)
		local robuxBalance = if p2 ~= nil then p2.robuxBalance else nil

		if robuxBalance == nil then
			v5.refreshFailed = "true"
		else
			v5.balanceAfter = tostring(robuxBalance)

			if balanceBefore ~= nil then
				v5.purchaseDetected = balanceBefore < robuxBalance and "true" or "false"
			end
		end

		sendBuildExperienceEvent("BUY_ROBUX_RETURN", granularity, v5)
	end, function()
		v5.refreshFailed = "true"
		sendBuildExperienceEvent("BUY_ROBUX_RETURN", granularity, v5)
	end)
end

local function useOpenBuyRobuxWebView(callback, p2)
	local title = useLocalization({
		title = LocalizationStrings.CREATOR_CREDIT_BUY_ROBUX_SHEET_TITLE
	}).title
	local v5 = useOpenWebView()
	local ref = React.useRef(false)

	local ref2 = if FFlagBuildExperienceAdsAndRobuxTelemetry then React.useRef(nil) else nil

	local ref3 = if FFlagBuildExperienceAdsAndRobuxTelemetry then React.useRef(nil) else nil

	local v6 = React.useCallback(function()
		if not ref.current then
			return
		end

		ref.current = false

		if callback then
			callback()
		end
	end, { callback })
	local v7

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		v7 = React.useCallback(function()
			if ref3 ~= nil then
				ref3.current = nil
			end

			local current = if ref2 ~= nil then ref2.current else nil

			if ref2 ~= nil and current ~= nil then
				ref2.current = nil
				reportBuyRobuxReturn(current)
			end

			if fFlagAppNavMyStatsTab then
				v6()
			end
		end, { v6 })
	else
		v7 = nil
	end

	React.useEffect(function()
		if callback == nil then
			return function() end
		end

		local onUnhideConnection = (p2 or AppLifecycleObserverService).OnUnhide:Connect(v6)
		return function()
			ref.current = false
			onUnhideConnection:Disconnect()
		end
	end, { p2, v6, callback })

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

	return React.useCallback(function(p3)
		ref.current = callback ~= nil
		local purchaseRobuxUrl = getPurchaseRobuxUrl(p3)

		if ref2 ~= nil and ref3 ~= nil then
			ref2.current = nil

			if ref3.current ~= nil then
				ref3.current()
				ref3.current = nil
			end

			if p3 ~= nil then
				local v8 = ref2
				local v9 = {
					attempt = p3,
					openedAtMillis = DateTime.now().UnixTimestampMillis,
					balanceBefore = 0
				}
				local data = CreatorCredit.getCreatorCreditStore(false).getQuotaSummarySignals().data(false)
				local v10 = if data ~= nil then data.robuxBalance else nil

				v9.balanceBefore = v10
				v8.current = v9

				local v11, v12 = openWebViewSession(purchaseRobuxUrl, title, v7)
				ref3.current = v12
				return
			end
		end

		local v10 = if callback ~= nil then v6 else nil
		v5(purchaseRobuxUrl, title, v10)
	end, { v6, callback, v5, title, v7 })
end

return useOpenBuyRobuxWebView
