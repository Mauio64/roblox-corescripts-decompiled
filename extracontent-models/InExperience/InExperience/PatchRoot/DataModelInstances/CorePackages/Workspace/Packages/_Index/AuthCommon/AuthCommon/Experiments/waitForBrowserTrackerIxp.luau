local parent = script:FindFirstAncestor("AuthCommon").Parent

require(parent.LuauPolyfill)
local Promise = require(parent.Promise)

local function isSettled(browserTrackerLayerLoadingStatus): boolean -- 2 equivalent calls inferred from this helper
	return browserTrackerLayerLoadingStatus ~= Enum.IXPLoadingStatus.None
		and browserTrackerLayerLoadingStatus ~= Enum.IXPLoadingStatus.Pending
end

return function(object, duration: number)
	local lastTime = os.clock()
	local browserTrackerLayerLoadingStatus = object:GetBrowserTrackerLayerLoadingStatus()

	local function makeResult(outcome: string) -- 2 equivalent calls inferred from this helper
		return {
			ready = outcome == "alreadyInitialized" or outcome == "initialized",
			outcome = outcome,
			initialStatus = browserTrackerLayerLoadingStatus.Name,
			elapsedMs = math.floor((os.clock() - lastTime) * 1000)
		}
	end

	if not isSettled(browserTrackerLayerLoadingStatus) then -- inferred equivalent call
		return Promise.new(function(callback)
			local onBrowserTrackerLayerLoadingStatusChangedConnection = nil
			local flag = false
			local function finish(outcome: string) -- 1 equivalent call inferred from this helper
				if flag then
					return
				end

				flag = true

				if onBrowserTrackerLayerLoadingStatusChangedConnection then
					onBrowserTrackerLayerLoadingStatusChangedConnection:Disconnect()
				end

				callback(makeResult(outcome)) -- inferred equivalent call
			end

			onBrowserTrackerLayerLoadingStatusChangedConnection = object.OnBrowserTrackerLayerLoadingStatusChanged:Connect(function()
				local browserTrackerLayerLoadingStatus2 = object:GetBrowserTrackerLayerLoadingStatus()

				if isSettled(browserTrackerLayerLoadingStatus2) then -- inferred equivalent call
					finish(browserTrackerLayerLoadingStatus2 == Enum.IXPLoadingStatus.Initialized and "initialized" or "error") -- inferred equivalent call
				end
			end)

			task.delay(duration, function()
				if flag then
					return
				end

				flag = true

				if onBrowserTrackerLayerLoadingStatusChangedConnection then
					onBrowserTrackerLayerLoadingStatusChangedConnection:Disconnect()
				end

				callback({
					ready = false,
					outcome = "timeout",
					initialStatus = browserTrackerLayerLoadingStatus.Name,
					elapsedMs = math.floor((os.clock() - lastTime) * 1000)
				})
			end)
		end)
	end

	return Promise.resolve(makeResult(browserTrackerLayerLoadingStatus == Enum.IXPLoadingStatus.Initialized and "alreadyInitialized" or "error")) -- inferred equivalent call
end
