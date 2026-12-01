local localUserIdStore = require("@luauforge/bundled/fTJ").LocalUserIdStore
local module = require("@luauforge/bundled/fTl")
require("@luauforge/bundled/fTx")
local createSessionScopedSignal = require("@luauforge/bundled/fTK").createSessionScopedSignal
local url = require("@luauforge/bundled/fTt").Url

local module2 = require("@luauforge/bundled/fTw")

local fFlagAppIaHomeCampaignDeepLink = require("@luauforge/bundled/fTi").FFlagAppIaHomeCampaignDeepLink
local fFlagAppIaHomeShowCampaignTab = require("@luauforge/bundled/fTi").FFlagAppIaHomeShowCampaignTab
local fFlagCampaignDeepLinkRefreshEligibility = require("@luauforge/bundled/fTi").FFlagCampaignDeepLinkRefreshEligibility
local module3 = require("@luauforge/bundled/fTL")
local module4 = require("@luauforge/bundled/fTM")

local sessionScopedSignal, v5 = createSessionScopedSignal(false)

local sessionScopedSignal2, v6 = createSessionScopedSignal(nil)

local module5 = require("@luauforge/bundled/fTB")
local campaignLocalizations = module5.CampaignLocalizations
local fFlagClaimSheetWaitForCampaignStrings = module5.Flags.FFlagClaimSheetWaitForCampaignStrings
local getCampaignLocalizations = campaignLocalizations.getCampaignLocalizations
local setCampaignLocalizations = campaignLocalizations.setCampaignLocalizations
local campaignStringsLoadingStatus = module5.CampaignStringsLoadingStatus

local setStringsLoadingStatus = campaignLocalizations.setStringsLoadingStatus

local sessionScopedSignal3, v7 = createSessionScopedSignal(nil)

local function parseLocalizations(localizedStrings)
	local localizations = {}

	for k, item in localizedStrings do
		if not (type(k) == "string" and type(item) == "string") then
			continue
		end

		localizations[k] = item
	end

	return localizations
end

local function isForPreviousUser(p2): boolean
	return localUserIdStore.getCurrentUserId(false) ~= p2
end

local function requestEligibility(callback)
	return callback(`{url.APIS_URL}marketplace-widgets/v1/campaign/eligibility`, "GET")
end

local function fetchCampaignEligibility(callback)
	local currentUserId = localUserIdStore.getCurrentUserId(false)
	local v8 = if fFlagAppIaHomeCampaignDeepLink then sessionScopedSignal3(false) else nil

	if v8 and v8:getStatus() == module.Status.Started then
		return v8
	end

	if fFlagClaimSheetWaitForCampaignStrings then
		setStringsLoadingStatus(campaignStringsLoadingStatus.Pending)
	end

	local v9

	if fFlagAppIaHomeShowCampaignTab then
		v9 = module.retryWithDelay(requestEligibility, module3, module4 / 1000, callback)
	else
		v9 = callback(`{url.APIS_URL}marketplace-widgets/v1/campaign/eligibility`, "GET")
	end

	local v10 = v9:andThen(function(p2)
		if fFlagAppIaHomeShowCampaignTab and localUserIdStore.getCurrentUserId(false) ~= currentUserId then
			return
		end

		local tabTitle = p2.responseBody.tabTitle
		v5(p2.responseBody.isEligible == true)

		if type(tabTitle) ~= "string" or tabTitle == "" then
			tabTitle = nil
		end

		v6(tabTitle)
		local localizedStrings = p2.responseBody.localizedStrings

		if type(localizedStrings) == "table" then
			setCampaignLocalizations(parseLocalizations(localizedStrings))
		end

		if fFlagClaimSheetWaitForCampaignStrings then
			setStringsLoadingStatus(campaignStringsLoadingStatus.Ready)
		end
	end):catch(function(p2)
		if fFlagAppIaHomeShowCampaignTab then
			if localUserIdStore.getCurrentUserId(false) == currentUserId then
				v5(false)
				v6(nil)

				if fFlagClaimSheetWaitForCampaignStrings then
					setStringsLoadingStatus(campaignStringsLoadingStatus.Unavailable)
				end
			end
		else
			v5(false)
			v6(nil)

			if fFlagClaimSheetWaitForCampaignStrings then
				setStringsLoadingStatus(campaignStringsLoadingStatus.Unavailable)
			end
		end

		return module.reject(p2)
	end)

	if fFlagAppIaHomeCampaignDeepLink then
		v7(v10)
	end

	return v10
end

return {
	getIsEligible = sessionScopedSignal,
	getTabTitle = sessionScopedSignal2,
	getCampaignLocalizations = getCampaignLocalizations,
	setCampaignLocalizations = setCampaignLocalizations,
	fetchCampaignEligibility = fetchCampaignEligibility,
	awaitIsEligible = function(p2, p3)
		local v8 = sessionScopedSignal3(false)

		if
			fFlagCampaignDeepLinkRefreshEligibility and p3
			or not v8
			or v8:getStatus() == module.Status.Rejected
		then
			v8 = fetchCampaignEligibility(p2)
		end

		return v8:andThen(function()
			if fFlagCampaignDeepLinkRefreshEligibility and p3 then
				module2.markAllStale()
				module2.requestRefetch()
			end

			return sessionScopedSignal(false) and sessionScopedSignal2(false) ~= nil
		end):catch(function(): boolean
			return false
		end)
	end
}
