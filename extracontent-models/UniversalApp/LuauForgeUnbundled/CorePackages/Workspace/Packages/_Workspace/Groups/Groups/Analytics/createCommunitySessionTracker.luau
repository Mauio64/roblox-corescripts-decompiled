local AppAttention = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/AppAttention")
require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Signals")

local EventNames = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Analytics/EventNames")

local v5 = {
	delay = function(duration, callback)
		return task.delay(duration, callback)
	end,
	cancel = function(p2)
		task.cancel(p2)
	end
}

local function defaultClock()
	return DateTime.now().UnixTimestampMillis
end

local function defaultNewId()
	local HttpService = game:GetService("HttpService")
	return HttpService:GenerateGUID(false)
end

local function createCommunitySessionTracker(data)
	local fireEvent = data.fireEvent
	local getIsActive = data.getIsActive
	local inputActivity = data.inputActivity
	local clock = data.clock or defaultClock
	local newId = data.newId or defaultNewId
	local scheduler = data.scheduler or v5

	return {
		start = function(data2)
			local v6 = ""
			local v7 = 0
			local count = 0
			local flag = false
			local v8 = nil

			local function withSession(items)
				local result = {
					pageRoute = data2.pageRoute,
					groupId = data2.groupId,
					locationTab = data2.locationTab,
					sessionId = v6
				}

				for k, item in items do
					result[k] = item
				end

				return result
			end

			local function sendHeartbeat()
				count += 1

				local communityActivityTimeSlice = EventNames.CommunityActivityTimeSlice
				local v10 = {
					sequenceNumber = count,
					timeSinceLastAction = inputActivity.getTimeSinceLastAction()
				}
				local v11 = {
					pageRoute = data2.pageRoute,
					groupId = data2.groupId,
					locationTab = data2.locationTab,
					sessionId = v6
				}

				for k, v12 in v10 do
					v11[k] = v12
				end

				fireEvent(communityActivityTimeSlice, v11)
			end

			local function scheduleHeartbeat()
				v8 = scheduler.delay(5, function()
					v8 = nil
					count += 1

					local communityActivityTimeSlice = EventNames.CommunityActivityTimeSlice
					local v10 = {
						sequenceNumber = count,
						timeSinceLastAction = inputActivity.getTimeSinceLastAction()
					}
					local v11 = {
						pageRoute = data2.pageRoute,
						groupId = data2.groupId,
						locationTab = data2.locationTab,
						sessionId = v6
					}

					for k, v12 in v10 do
						v11[k] = v12
					end

					fireEvent(communityActivityTimeSlice, v11)

					scheduleHeartbeat()
				end)
			end

			local function beginSession()
				flag = true
				v6 = newId()
				v7 = clock()
				count = 0
				inputActivity.reset()
				local communitySessionStart = EventNames.CommunitySessionStart
				local v10 = { enterFrom = data2.enterFrom }
				local v11 = {
					pageRoute = data2.pageRoute,
					groupId = data2.groupId,
					locationTab = data2.locationTab,
					sessionId = v6
				}

				for k, v12 in v10 do
					v11[k] = v12
				end

				fireEvent(communitySessionStart, v11)
				count += 1

				local communityActivityTimeSlice = EventNames.CommunityActivityTimeSlice
				local v13 = {
					sequenceNumber = count,
					timeSinceLastAction = inputActivity.getTimeSinceLastAction()
				}
				local v14 = {
					pageRoute = data2.pageRoute,
					groupId = data2.groupId,
					locationTab = data2.locationTab,
					sessionId = v6
				}

				for k, v15 in v13 do
					v14[k] = v15
				end

				fireEvent(communityActivityTimeSlice, v14)

				v8 = scheduler.delay(5, function()
					v8 = nil
					count += 1

					local communityActivityTimeSlice2 = EventNames.CommunityActivityTimeSlice
					local v16 = {
						sequenceNumber = count,
						timeSinceLastAction = inputActivity.getTimeSinceLastAction()
					}
					local v17 = {
						pageRoute = data2.pageRoute,
						groupId = data2.groupId,
						locationTab = data2.locationTab,
						sessionId = v6
					}

					for k, v18 in v16 do
						v17[k] = v18
					end

					fireEvent(communityActivityTimeSlice2, v17)

					scheduleHeartbeat()
				end)
			end

			local function endSession()
				flag = false

				if v8 ~= nil then
					scheduler.cancel(v8)
					v8 = nil
				end

				local communitySessionEnd = EventNames.CommunitySessionEnd
				local v10 = {
					sessionDuration = math.max(0, clock() - v7)
				}
				local v11 = {
					pageRoute = data2.pageRoute,
					groupId = data2.groupId,
					locationTab = data2.locationTab,
					sessionId = v6
				}

				for k, v12 in v10 do
					v11[k] = v12
				end

				fireEvent(communitySessionEnd, v11)
			end

			local function getIsInactive(p2): boolean
				return not getIsActive(p2)
			end

			if getIsActive(false) then
				beginSession()
			end

			local v9 = AppAttention.observeAway(getIsInactive, {
				onLeave = function()
					if flag then
						endSession()
					end
				end,
				onReturn = function()
					if not flag then
						beginSession()
					end
				end
			})

			return function()
				v9()

				if flag then
					endSession()
				end
			end
		end
	}
end

return createCommunitySessionTracker
