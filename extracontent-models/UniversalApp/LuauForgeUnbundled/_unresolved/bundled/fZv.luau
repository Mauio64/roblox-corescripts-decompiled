local localUserIdStore = require("@luauforge/bundled/fZw").LocalUserIdStore
local module = require("@luauforge/bundled/fYY")
require("@luauforge/bundled/fZk")
local createSessionScopedSignal = require("@luauforge/bundled/fZx").createSessionScopedSignal
local url = require("@luauforge/bundled/fZg").Url

local module2 = require("@luauforge/bundled/fZj")
local module3 = require("@luauforge/bundled/fZy")

local fFlagAppIaHomeCampaignDeepLink = require("@luauforge/bundled/fYV").FFlagAppIaHomeCampaignDeepLink
local fFlagAppIaHomeShowCampaignTab = require("@luauforge/bundled/fYV").FFlagAppIaHomeShowCampaignTab
local fFlagCampaignDeepLinkRefreshEligibility = require("@luauforge/bundled/fYV").FFlagCampaignDeepLinkRefreshEligibility
local fFlagCampaignHideTabAtEnd = require("@luauforge/bundled/fYV").FFlagCampaignHideTabAtEnd
local module4 = require("@luauforge/bundled/fZz")
local module5 = require("@luauforge/bundled/fZA")

local sessionScopedSignal, v5 = createSessionScopedSignal(false)

local sessionScopedSignal2, v6 = createSessionScopedSignal(nil)

local module6 = require("@luauforge/bundled/fZo")
local campaignLocalizations = module6.CampaignLocalizations
local fFlagClaimSheetWaitForCampaignStrings = module6.Flags.FFlagClaimSheetWaitForCampaignStrings
local getCampaignLocalizations = campaignLocalizations.getCampaignLocalizations
local setCampaignLocalizations = campaignLocalizations.setCampaignLocalizations
local campaignStringsLoadingStatus = module6.CampaignStringsLoadingStatus

local setStringsLoadingStatus = campaignLocalizations.setStringsLoadingStatus

local sessionScopedSignal3, v7 = createSessionScopedSignal(nil)
local v8, v9

if fFlagCampaignHideTabAtEnd then
	v8, v9 = createSessionScopedSignal(nil)
else
	v9 = nil
end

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

local v10 = nil
local thread = nil
local onUnhideConnection = nil

local function cancelEndTimer()
	if thread ~= nil then
		task.cancel(thread)
		thread = nil
	end
end

local function hideTabIfEnded()
	local v11 = v10

	if v11 == nil then
		return
	end

	local v12 = v11 - DateTime.now().UnixTimestamp

	if v12 > 0 then
		thread = task.delay(math.min(v12, 86400), function()
			thread = nil
			hideTabIfEnded()
		end)
		return
	end

	v10 = nil
	v9(sessionScopedSignal2(false))
	v5(false)
	v6(nil)
end

local function listenForUnhide()
	if onUnhideConnection ~= nil then
		return
	end

	local v11 = module3()

	if v11 ~= nil then
		onUnhideConnection = v11.OnUnhide:Connect(function()
			if thread ~= nil then
				task.cancel(thread)
				thread = nil
			end

			hideTabIfEnded()
		end)
	end
end

local function fetchCampaignEligibility(callback)
	local currentUserId = localUserIdStore.getCurrentUserId(false)
	local v11 = if fFlagAppIaHomeCampaignDeepLink then sessionScopedSignal3(false) else nil

	if v11 and v11:getStatus() == module.Status.Started then
		return v11
	end

	if fFlagClaimSheetWaitForCampaignStrings then
		setStringsLoadingStatus(campaignStringsLoadingStatus.Pending)
	end

	local v12

	if fFlagAppIaHomeShowCampaignTab then
		v12 = module.retryWithDelay(requestEligibility, module4, module5 / 1000, callback)
	else
		v12 = callback(`{url.APIS_URL}marketplace-widgets/v1/campaign/eligibility`, "GET")
	end

	local v13 = v12:andThen(function(p2)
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

		if fFlagCampaignHideTabAtEnd then
			if thread ~= nil then
				task.cancel(thread)
				thread = nil
			end

			v9(nil)
			local endsAt = p2.responseBody.endsAt

			if p2.responseBody.isEligible ~= true or type(endsAt) ~= "number" then
				endsAt = nil
			end

			v10 = endsAt

			if v10 ~= nil then
				hideTabIfEnded()

				if onUnhideConnection ~= nil then
					return
				end

				local v15 = module3()

				if v15 ~= nil then
					onUnhideConnection = v15.OnUnhide:Connect(function()
						if thread ~= nil then
							task.cancel(thread)
							thread = nil
						end

						hideTabIfEnded()
					end)
				end
			end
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
		v7(v13)
	end

	return v13
end

local v11 = {
	getIsEligible = sessionScopedSignal,
	getTabTitle = sessionScopedSignal2,
	getCampaignLocalizations = getCampaignLocalizations,
	setCampaignLocalizations = setCampaignLocalizations,
	fetchCampaignEligibility = fetchCampaignEligibility,
	awaitIsEligible = function(p2, p3)
		local v12 = sessionScopedSignal3(false)

		if
			fFlagCampaignDeepLinkRefreshEligibility and p3
			or not v12
			or v12:getStatus() == module.Status.Rejected
		then
			v12 = fetchCampaignEligibility(p2)
		end

		return v12:andThen(function()
			if fFlagCampaignDeepLinkRefreshEligibility and p3 then
				module2.markAllStale()
				module2.requestRefetch()
			end

			return sessionScopedSignal(false) and sessionScopedSignal2(false) ~= nil
		end):catch(function(): boolean
			return false
		end)
	end,
	getEndedTabTitle = 0
}

if not fFlagCampaignHideTabAtEnd then
	v8 = nil
end

v11.getEndedTabTitle = v8
return v11
