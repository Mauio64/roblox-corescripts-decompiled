local appPage = require("@luauforge/bundled/ibk").AppPage
local module = require("@luauforge/bundled/ibq")
local module2 = require("@luauforge/bundled/ibt")
local module3 = require("@luauforge/bundled/ibK")

local module4 = require("@luauforge/bundled/ibL")
local module5 = require("@luauforge/bundled/icc")
local module6 = require("@luauforge/bundled/ibE")
local module7 = require("@luauforge/bundled/ibY")
local module8 = require("@luauforge/bundled/icb")
local module9 = require("@luauforge/bundled/idG")
local module10 = require("@luauforge/bundled/idH")

local module11 = require("@luauforge/bundled/ibF")
local module12 = require("@luauforge/bundled/idI")

local v5 = {
	MissingPurchaseFlowUuid = "MissingPurchaseFlowUuid",
	MissingInputData = "MissingInputData",
	MissingRobuxBalance = "MissingRobuxBalance",
	ContentNotReady = "ContentNotReady",
	PageFetchFailed = "PageFetchFailed"
}

local v6 = {
	{ maxSec = 0.5, label = "0-0.5" },
	{ maxSec = 1, label = "0.5-1" },
	{ maxSec = 1.5, label = "1-1.5" },
	{ maxSec = 2, label = "1.5-2" },
	{ maxSec = 5, label = "2-5" },
	{ maxSec = 10, label = "5-10" }
}

local function getSecondsToContentBucket(p2)
	if p2 == nil then
		return "unknown"
	end

	local v7 = os.clock() - p2

	for k, v8 in v6 do
		if v7 <= v8.maxSec then
			return v8.label
		end
	end

	return "10+"
end

local function getSnapshotCoverage(data, data2): string
	local v7 = data2.seenProducts ~= data.seenProducts
		or data2.seenSubscriptionProducts ~= data.seenSubscriptionProducts
	local v8 = data2.seenSections ~= data.seenSections

	if v7 and v8 then
		return "missedBoth"
	end

	if v7 then
		return "missedProducts"
	end

	if v8 then
		return "missedSections"
	end

	return "complete"
end

local function trackSnapshotCoverage(data, p2, window)
	local trackCounter = module4.trackCounter
	local impressionMetadata = module8(p2).getImpressionMetadata()
	local v8 = impressionMetadata.seenProducts ~= data.seenProducts
		or impressionMetadata.seenSubscriptionProducts ~= data.seenSubscriptionProducts
	local v9 = impressionMetadata.seenSections ~= data.seenSections

	trackCounter("PageContentSnapshotCoverage", {
		result = v8 and v9 and "missedBoth" or v8 and "missedProducts" or v9 and "missedSections" or "complete",
		window = window
	})
end

local function getSkippedReason(data): nil | string
	if module11 and data.isPageFetchFailed then
		return "PageFetchFailed"
	end

	if data.purchaseFlowUuid == nil or data.purchaseFlowUuid == "" then
		return "MissingPurchaseFlowUuid"
	end

	if data.inputData == nil then
		return "MissingInputData"
	end

	if module12 then
		return nil
	end

	if not data.isBalanceFetchSettled then
		return "MissingRobuxBalance"
	end

	if module11 and not data.isRenderedReady then
		return "ContentNotReady"
	end

	return nil
end

local function useTrackBuyRobuxPageShown(current, p2)
	local v7 = module2.useInputData(appPage.BuyRobux, module6.PageEntryIdentifier)
	local v8 = module3.useSignalState(module7().getSignal(module6.PageScopeFieldRobuxBalanceFetchSettled))

	local v9 = if module11 then module2.useUiStatus(appPage.BuyRobux) == module2.UiStatus.Error else nil

	local v10 = p2
	local v11

	if module11 then
		v11 = module3.useSignalState(module7().getSignal(module6.PageScopeFieldHasRenderedSduiContent)) == true
	else
		v11 = nil
	end

	if module11 then
		v10 = p2

		if v10 then
			v10 = v11 == true and v9 ~= true
		end
	end

	local v12

	if module12 then
		v10 = p2 and v9 ~= true
		v12 = true
	else
		v12 = v8
	end

	local ref = module.useRef(nil)

	local ref2 = if module12 then module.useRef(nil) else nil

	local ref3 = if module12 then module.useRef(false) else nil

	local ref4 = if module12 then module.useRef(nil) else nil

	local ref5 = if module12 then module.useRef(nil) else nil

	local ref6 = module.useRef(nil)
	ref6.current = {
		purchaseFlowUuid = current,
		isPageDataReady = p2,
		isRenderedReady = v11,
		isPageFetchFailed = v9,
		inputData = v7,
		isBalanceFetchSettled = v8
	}

	module.useEffect(function()
		if current == nil or current == "" or ref.current == current or not v10 or v7 == nil or not v12 then
			return
		end

		ref.current = current
		module10(module8(current), v7)
		module4.trackCounter("PageShownTracked")
	end, { v7, v10, current, v12 })

	if module12 then
		module.useEffect(function()
			if not v11 or current == nil or ref.current ~= current or ref2.current == current then
				return
			end

			ref2.current = current
			local v13 = current
			local v14 = module9(module8(v13))
			ref4.current = v14
			ref5.current = task.delay(1, function()
				ref5.current = nil
				trackSnapshotCoverage(v14, v13, "1s")
			end)

			if not ref3.current then
				ref3.current = true
				local trackCounter = module4.trackCounter
				local v16 = { elapsedBucket = 0 }

				local v17 = module7().get(module6.PageScopeFieldPageStartedAt)
				local v18

				if v17 == nil then
					v18 = "unknown"
				else
					local v19 = os.clock() - v17
					local flag = true

					for k, v20 in v6 do
						if v19 <= v20.maxSec then
							v18 = v20.label
							flag = false
							break
						end
					end

					if flag then
						v18 = "10+"
					end
				end

				v16.elapsedBucket = v18
				trackCounter("PageContentRendered", v16)
			end
		end, { v11, current, v7, v10 })
	end

	module.useEffect(function()
		return function()
			local current2 = ref6.current

			if current2 == nil or not current2.isPageDataReady then
				return
			end

			if module12 then
				if not ref3.current and ref.current ~= nil and ref.current == current2.purchaseFlowUuid then
					module4.trackCounter("PageContentNotRendered")
				end

				local current3 = ref4.current
				local purchaseFlowUuid = current2.purchaseFlowUuid

				if current3 ~= nil and purchaseFlowUuid ~= nil and ref2.current == purchaseFlowUuid then
					trackSnapshotCoverage(current3, purchaseFlowUuid, "close")
				end
			end

			if ref.current ~= nil and ref.current == current2.purchaseFlowUuid then
				return
			end

			local v13

			if module11 and current2.isPageFetchFailed then
				v13 = v5.PageFetchFailed
			elseif current2.purchaseFlowUuid == nil or current2.purchaseFlowUuid == "" then
				v13 = v5.MissingPurchaseFlowUuid
			elseif current2.inputData == nil then
				v13 = v5.MissingInputData
			elseif not module12 then
				if current2.isBalanceFetchSettled then
					if module11 and not current2.isRenderedReady then
						v13 = v5.ContentNotReady
					end
				else
					v13 = v5.MissingRobuxBalance
				end
			end

			if v13 ~= nil then
				module4.trackCounter("PageShownSkipped", { reason = v13 })
			end
		end
	end, {})

	module.useEffect(function()
		return function()
			if module12 then
				local v13 = ref5

				if v13.current ~= nil then
					task.cancel(v13.current)
					v13.current = nil
				end
			end

			if current ~= nil then
				module5.remove(current)
			end
		end
	end, { current })
end

return useTrackBuyRobuxPageShown
