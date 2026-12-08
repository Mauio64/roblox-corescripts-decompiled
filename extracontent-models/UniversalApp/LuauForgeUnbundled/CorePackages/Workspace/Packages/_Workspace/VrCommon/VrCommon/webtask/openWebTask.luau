local RunService = game:GetService("RunService")

local linkingProtocol = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/LinkingProtocol").LinkingProtocol
require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/LuauPolyfill")
local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/Promise")

local WebTaskCounters = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/VrCommon/webtask/WebTaskCounters")
local WebTaskPage = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/VrCommon/webtask/WebTaskPage")
local buildLoginRedirectUrl = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/VrCommon/webtask/buildLoginRedirectUrl")
local buildWebTaskUri = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/VrCommon/webtask/buildWebTaskUri")
local module6 = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/VrCommon/webtask/fetchAuthTicket")
local getLocalUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/VrCommon/webtask/getLocalUserId")
local isAvailable = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/VrCommon/webtask/isAvailable")

local v5 = { VRSettings = true }

local v6 = nil

local function isStudio()
	return RunService:IsStudio()
end

local v7 = {}

local function isTimeout(p2): boolean
	return p2 == v7
end

local function withTimeout(p2, p3, delay2)
	return Promise.race({
		p2,
		delay2(p3):andThen(function()
			return Promise.reject(v7)
		end)
	})
end

local function openWebTask(p2, p3, data)
	if v6 ~= nil then
		return Promise.resolve("Ignored")
	end

	local counters = data and data.counters or WebTaskCounters.default
	local getUserId = data and data.getUserId or getLocalUserId
	local v8 = not (p3 and v5[p3.source]) and "Unknown" or p3.source
	local returnPath = WebTaskPage.getReturnPath(p2)
	local v9 = not returnPath and "Unknown" or p2
	counters.track("Requested", v8, v9)

	local function fail(p4): string
		counters.track("Failed", v8, v9, p4)
		return "Failed"
	end

	if returnPath == nil then
		local resolve = Promise.resolve
		counters.track("Failed", v8, v9, "UnknownPage")

		return resolve("Failed")
	elseif (data and data.isAvailable or isAvailable)() then
		if (data and data.isStudio or isStudio)() then
			local resolve = Promise.resolve
			counters.track("Failed", v8, v9, "Studio")

			return resolve("Failed")
		else
			local userId = getUserId()

			if userId == nil then
				local resolve = Promise.resolve
				counters.track("Failed", v8, v9, "NoUser")

				return resolve("Failed")
			else
				local linking = data and data.linking or linkingProtocol.default
				local fetchAuthTicket = data and data.fetchAuthTicket or module6
				local v10 = {}
				v6 = v10

				local v11 = false
				local function release()
					if not v11 and v6 == v10 then
						v6 = nil
					end
				end
				local function releaseAfterNativeOpen()
					v11 = false

					if not v11 and v6 == v10 then
						v6 = nil
					end
				end

				local delay2 = data and data.delay or Promise.delay
				local v12 = withTimeout(Promise.try(fetchAuthTicket), 10, delay2):andThen(function(p4)
					if getUserId() ~= userId then
						counters.track("Failed", v8, v9, "UserChanged")
						return "Failed"
					end

					local v13 = buildWebTaskUri(buildLoginRedirectUrl(returnPath, p4, userId))
					v11 = true
					local v14 = Promise.try(function()
						return linking:openURL(v13)
					end)

					v14:finally(releaseAfterNativeOpen)
					delay2(60):andThen(releaseAfterNativeOpen)
					return withTimeout(v14, 10, delay2):andThen(function(p5): string
						v11 = false

						if p5 == true then
							counters.track("Opened", v8, p2)
							return "Opened"
						end

						counters.track("Failed", v8, v9, "OpenFailed")
						return "Failed"
					end, function(p5): string
						if p5 == v7 then
							counters.track("OpenUnconfirmed", v8, p2)
							return "Ignored"
						end

						v11 = false
						counters.track("Failed", v8, v9, "OpenFailed")
						return "Failed"
					end)
				end, function(p4): string
					local v13 = p4 == v7 and "Timeout" or "TicketFailed"
					counters.track("Failed", v8, v9, v13)
					return "Failed"
				end):catch(function(): string
					counters.track("Failed", v8, v9, "OpenFailed")
					return "Failed"
				end):andThen(function(p4)
					if not v11 and v6 == v10 then
						v6 = nil
					end

					return p4
				end)

				v12:finally(release)
				return v12
			end
		end
	else
		local resolve = Promise.resolve
		counters.track("Failed", v8, v9, "Unavailable")

		return resolve("Failed")
	end
end

return openWebTask
