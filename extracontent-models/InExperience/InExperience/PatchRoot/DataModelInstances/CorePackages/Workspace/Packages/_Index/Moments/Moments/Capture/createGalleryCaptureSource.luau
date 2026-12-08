local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local SharedFlags = require(parent.SharedFlags)
local Signals = require(parent.Signals)

local FFlagMomentsCreationEntryOutcome = require(Moments.Flags.FFlagMomentsCreationEntryOutcome)
local MomentsCommon = require(parent.MomentsCommon)
local FFlagMomentsCreationGalleryExitAnalytics = MomentsCommon.Flags.FFlagMomentsCreationGalleryExitAnalytics

local FFlagMyStatsMediaSelector = SharedFlags.FFlagMyStatsMediaSelector

local function isCaptureEligible(p): boolean -- 1 equivalent call inferred from this helper
	return p.CaptureType ~= Enum.CaptureType.Video or p.TimeLength == nil or not (p.TimeLength < 1)
end

local function createGalleryCaptureSource(p, callback, options)
	local v = p or game:GetService("CaptureService")
	local v2 = options or {}

	local signal, v3 = Signals.createSignal({})
	local signal2, v4 = Signals.createSignal(false)
	local getTotalCaptureCount, v5

	if FFlagMomentsCreationGalleryExitAnalytics then
		getTotalCaptureCount, v5 = Signals.createSignal(0)
	else
		getTotalCaptureCount = nil
		v5 = nil
	end

	local v6 = nil

	local function appendCurrentPage()
		local clone = table.clone(signal(false))

		for _, v7 in v6:GetCurrentPage() do
			if isCaptureEligible(v7) then -- inferred equivalent call
				table.insert(clone, v7)
			end
		end

		v3(clone)

		if FFlagMomentsCreationGalleryExitAnalytics and getTotalCaptureCount ~= nil and v5 ~= nil then
			v5(getTotalCaptureCount(false) + #v6:GetCurrentPage())
		end

		v4(v6.IsFinished == true)
	end

	local function fetchInitial() -- 1 equivalent call inferred from this helper
		task.spawn(function()
			local success, result = pcall(function()
				local capturesFromGalleryAsync, v7 = v:ReadCapturesFromGalleryAsync(
					not FFlagMyStatsMediaSelector and {} or v2,
					true
				)
				v6 = v7
				return capturesFromGalleryAsync
			end)

			if success and v6 ~= nil and result == Enum.ReadCapturesFromGalleryResult.Success then
				appendCurrentPage()

				if callback ~= nil then
					local v7 = signal(false)
					local v8

					if FFlagMomentsCreationGalleryExitAnalytics and getTotalCaptureCount ~= nil then
						v8 = getTotalCaptureCount(false)
					end

					callback(v7, true, nil, v8)
				end
			else
				v6 = nil
				v4(true)

				if callback ~= nil then
					callback(
						{},
						false,
						FFlagMomentsCreationEntryOutcome and (success and result == Enum.ReadCapturesFromGalleryResult.NeedPermission and "permission_denied" or "read_error") or nil
					)
				end
			end
		end)
	end

	local function fetchMore()
		if v6 == nil or v6.IsFinished == true then
			return
		end

		task.spawn(function()
			if not pcall(function()
				v6:AdvanceToNextPageAsync()
			end) then
				return
			end

			appendCurrentPage()
		end)
	end

	fetchInitial() -- inferred equivalent call
	return {
		getCaptures = signal,
		getIsFinished = signal2,
		getTotalCaptureCount = getTotalCaptureCount,
		fetchMore = fetchMore
	}
end

return createGalleryCaptureSource
