require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/LuauPolyfill")
local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/Promise")

local function isSettled(p2): boolean
	return p2 ~= Enum.IXPLoadingStatus.None and p2 ~= Enum.IXPLoadingStatus.Pending
end

return function(object, duration)
	local lastTime = os.clock()
	local browserTrackerLayerLoadingStatus = object:GetBrowserTrackerLayerLoadingStatus()

	local function makeResult(p2)
		return {
			ready = p2 == "alreadyInitialized" or p2 == "initialized",
			outcome = p2,
			initialStatus = browserTrackerLayerLoadingStatus.Name,
			elapsedMs = math.floor((os.clock() - lastTime) * 1000)
		}
	end

	local v5

	if browserTrackerLayerLoadingStatus == Enum.IXPLoadingStatus.None then
		v5 = false
	else
		v5 = browserTrackerLayerLoadingStatus ~= Enum.IXPLoadingStatus.Pending
	end

	if not v5 then
		return Promise.new(function(callback)
			local onBrowserTrackerLayerLoadingStatusChangedConnection = nil
			local flag = false
			local function finish(p2)
				if flag then
					return
				end

				flag = true

				if onBrowserTrackerLayerLoadingStatusChangedConnection then
					onBrowserTrackerLayerLoadingStatusChangedConnection:Disconnect()
				end

				callback({
					ready = p2 == "alreadyInitialized" or p2 == "initialized",
					outcome = p2,
					initialStatus = browserTrackerLayerLoadingStatus.Name,
					elapsedMs = math.floor((os.clock() - lastTime) * 1000)
				})
			end

			onBrowserTrackerLayerLoadingStatusChangedConnection = object.OnBrowserTrackerLayerLoadingStatusChanged:Connect(function()
				local browserTrackerLayerLoadingStatus2 = object:GetBrowserTrackerLayerLoadingStatus()
				local v6

				if browserTrackerLayerLoadingStatus2 == Enum.IXPLoadingStatus.None then
					v6 = false
				else
					v6 = browserTrackerLayerLoadingStatus2 ~= Enum.IXPLoadingStatus.Pending
				end

				if v6 then
					local v7 = browserTrackerLayerLoadingStatus2 == Enum.IXPLoadingStatus.Initialized
						and "initialized"
						or "error"

					if flag then
						return
					end

					flag = true

					if onBrowserTrackerLayerLoadingStatusChangedConnection then
						onBrowserTrackerLayerLoadingStatusChangedConnection:Disconnect()
					end

					callback({
						ready = v7 == "alreadyInitialized" or v7 == "initialized",
						outcome = v7,
						initialStatus = browserTrackerLayerLoadingStatus.Name,
						elapsedMs = math.floor((os.clock() - lastTime) * 1000)
					})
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

	local resolve = Promise.resolve
	local v6 = browserTrackerLayerLoadingStatus == Enum.IXPLoadingStatus.Initialized
		and "alreadyInitialized"
		or "error"
	return resolve({
		ready = v6 == "alreadyInitialized" or v6 == "initialized",
		outcome = v6,
		initialStatus = browserTrackerLayerLoadingStatus.Name,
		elapsedMs = math.floor((os.clock() - lastTime) * 1000)
	})
end
