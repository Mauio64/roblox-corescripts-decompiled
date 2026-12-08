local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Signals")

local FFlagMomentsCreationEntryOutcome = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsCreationEntryOutcome")
local fFlagMomentsCreationGalleryExitAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon").Flags.FFlagMomentsCreationGalleryExitAnalytics

local fFlagMyStatsMediaSelector = SharedFlags.FFlagMyStatsMediaSelector

local function isCaptureEligible(p2): boolean
	return p2.CaptureType ~= Enum.CaptureType.Video or p2.TimeLength == nil or not (p2.TimeLength < 1)
end

local function createGalleryCaptureSource(p2, callback, options)
	local v5 = p2 or game:GetService("CaptureService")
	local v6 = options or {}

	local signal, v7 = Signals.createSignal({})
	local signal2, v8 = Signals.createSignal(false)
	local v9, v10

	if fFlagMomentsCreationGalleryExitAnalytics then
		v9, v10 = Signals.createSignal(0)
	else
		v9 = nil
		v10 = nil
	end

	local v11 = nil

	local function appendCurrentPage()
		local clone = table.clone(signal(false))

		for k, v12 in v11:GetCurrentPage() do
			if
				v12.CaptureType ~= Enum.CaptureType.Video
				or v12.TimeLength == nil
				or not (v12.TimeLength < 1)
			then
				table.insert(clone, v12)
			end
		end

		v7(clone)

		if fFlagMomentsCreationGalleryExitAnalytics and v9 ~= nil and v10 ~= nil then
			v10(v9(false) + #v11:GetCurrentPage())
		end

		v8(v11.IsFinished == true)
	end

	local function fetchInitial()
		task.spawn(function()
			local success, result = pcall(function()
				local capturesFromGalleryAsync, v12 = v5:ReadCapturesFromGalleryAsync(
					not fFlagMyStatsMediaSelector and {} or v6,
					true
				)
				v11 = v12
				return capturesFromGalleryAsync
			end)

			if success and v11 ~= nil and result == Enum.ReadCapturesFromGalleryResult.Success then
				appendCurrentPage()

				if callback ~= nil then
					local v13 = signal(false)

					local v16 = if fFlagMomentsCreationGalleryExitAnalytics and v9 ~= nil then v9(false) else nil
					callback(v13, true, nil, v16)
				end
			else
				v11 = nil
				v8(true)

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
		if v11 == nil or v11.IsFinished == true then
			return
		end

		task.spawn(function()
			if not pcall(function()
				v11:AdvanceToNextPageAsync()
			end) then
				return
			end

			appendCurrentPage()
		end)
	end

	task.spawn(function()
		local success, result = pcall(function()
			local capturesFromGalleryAsync, v12 = v5:ReadCapturesFromGalleryAsync(
				not fFlagMyStatsMediaSelector and {} or v6,
				true
			)
			v11 = v12
			return capturesFromGalleryAsync
		end)

		if success and v11 ~= nil and result == Enum.ReadCapturesFromGalleryResult.Success then
			appendCurrentPage()

			if callback ~= nil then
				local v13 = signal(false)

				local v16 = if fFlagMomentsCreationGalleryExitAnalytics and v9 ~= nil then v9(false) else nil
				callback(v13, true, nil, v16)
			end
		else
			v11 = nil
			v8(true)

			if callback ~= nil then
				callback(
					{},
					false,
					FFlagMomentsCreationEntryOutcome and (success and result == Enum.ReadCapturesFromGalleryResult.NeedPermission and "permission_denied" or "read_error") or nil
				)
			end
		end
	end)

	return {
		getCaptures = signal,
		getIsFinished = signal2,
		getTotalCaptureCount = v9,
		fetchMore = fetchMore
	}
end

return createGalleryCaptureSource
