return {
	LOCAL_STORAGE_KEY = "CameraPerformanceUXUnixTimestamp",
	new = function(data)
		local now = data.now or os.time
		local delay = data.delay or task.delay
		local appStorageService = data.AppStorageService
		local function attemptToShow(p)
			if data.ixpEnabled() then
				local success, result = pcall(function()
					return data.IXPServiceWrapper:GetLayerData(data.ixpLayerName())
				end)

				if not (success and result and result.UXForCameraPerformanceEnabled) then
					return
				end
			end

			local v = now() - data.sessionStartUnixTime

			if not p and v < data.sessionDelaySec then
				delay(data.sessionDelaySec - v, function()
					attemptToShow(true)
				end)
				return
			end

			local success, result = pcall(function()
				return appStorageService:GetItem("CameraPerformanceUXUnixTimestamp")
			end)

			if not success then
				return
			end

			local v2 = tonumber(result)

			if now() - v2 < data.deviceDelaySec then
				return
			end

			pcall(function()
				appStorageService:SetItem("CameraPerformanceUXUnixTimestamp", (tostring(v2)))
				appStorageService:Flush()

				data.TrackerMenu:showPrompt(data.TrackerPromptType.LODCameraRecommendDisable)

				data.AnalyticsService:SendEventDeferred("client", "avatarChat", "UXForCameraPerformanceShown", {
					userId = data.getLocalUserId(),
					pid = tostring(data.getPlaceId())
				})
			end)
		end

		return {
			attemptToShow = function()
				attemptToShow(false)
			end
		}
	end
}
