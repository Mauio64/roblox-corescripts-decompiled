local parent = script:FindFirstAncestor("Groups").Parent

local AppAttention = require(parent.AppAttention)
require(parent.Signals)

local EventNames = require(script.Parent.EventNames)

local v = {
	delay = function(duration, callback)
		return task.delay(duration, callback)
	end,
	cancel = function(p)
		task.cancel(p)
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
	local scheduler = data.scheduler or v

	return {
		start = function(data2)
			local sessionId = ""
			local v2 = 0
			local count = 0
			local flag = false
			local v3 = nil

			local function withSession(items) -- 3 equivalent calls inferred from this helper
				local result = {
					pageRoute = data2.pageRoute,
					groupId = data2.groupId,
					locationTab = data2.locationTab,
					sessionId = sessionId
				}

				for k, item in items do
					result[k] = item
				end

				return result
			end

			local function sendHeartbeat() -- 3 equivalent calls inferred from this helper
				count += 1
				fireEvent(
					EventNames.CommunityActivityTimeSlice,
					withSession({ -- inferred equivalent call
						sequenceNumber = count,
						timeSinceLastAction = inputActivity.getTimeSinceLastAction()
					})
				)
			end

			local function scheduleHeartbeat()
				v3 = scheduler.delay(5, function()
					v3 = nil
					sendHeartbeat() -- inferred equivalent call
					scheduleHeartbeat()
				end)
			end

			local function beginSession()
				flag = true
				sessionId = newId()
				v2 = clock()
				count = 0
				inputActivity.reset()
				fireEvent(EventNames.CommunitySessionStart, withSession({ -- inferred equivalent call
					enterFrom = data2.enterFrom
				}))
				sendHeartbeat() -- inferred equivalent call
				v3 = scheduler.delay(5, function()
					v3 = nil
					sendHeartbeat() -- inferred equivalent call
					scheduleHeartbeat()
				end)
			end

			local function endSession()
				flag = false

				if v3 ~= nil then
					scheduler.cancel(v3)
					v3 = nil
				end

				fireEvent(EventNames.CommunitySessionEnd, withSession({ -- inferred equivalent call
					sessionDuration = math.max(0, clock() - v2)
				}))
			end

			local function getIsInactive(p): boolean
				return not getIsActive(p)
			end

			if getIsActive(false) then
				beginSession()
			end

			local v4 = AppAttention.observeAway(getIsInactive, {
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
				v4()

				if flag then
					endSession()
				end
			end
		end
	}
end

return createCommunitySessionTracker
