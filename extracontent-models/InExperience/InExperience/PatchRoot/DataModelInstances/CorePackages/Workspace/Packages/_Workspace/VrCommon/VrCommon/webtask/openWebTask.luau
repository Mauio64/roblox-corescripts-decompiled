local RunService = game:GetService("RunService")

local parent = script:FindFirstAncestor("VrCommon").Parent
local parent2 = script.Parent

local LinkingProtocol = require(parent.LinkingProtocol)
local linkingProtocol = LinkingProtocol.LinkingProtocol
require(parent.LuauPolyfill)
local Promise = require(parent.Promise)

local WebTaskCounters = require(parent2.WebTaskCounters)
local WebTaskPage = require(parent2.WebTaskPage)
local buildLoginRedirectUrl = require(parent2.buildLoginRedirectUrl)
local buildWebTaskUri = require(parent2.buildWebTaskUri)
local fetchAuthTicket = require(parent2.fetchAuthTicket)
local getLocalUserId = require(parent2.getLocalUserId)
local isAvailable = require(parent2.isAvailable)

local v = { VRSettings = true }

local v2 = nil

local function isStudio()
	return RunService:IsStudio()
end

local v3 = {}

local function isTimeout(p): boolean -- 2 equivalent calls inferred from this helper
	return p == v3
end

local function withTimeout(p, p2: number, delay)
	return Promise.race({
		p,
		delay(p2):andThen(function()
			return Promise.reject(v3)
		end)
	})
end

local function openWebTask(p, p2, data)
	if v2 ~= nil then
		return Promise.resolve("Ignored")
	end

	local counters = data and data.counters or WebTaskCounters.default
	local getUserId = data and data.getUserId or getLocalUserId
	local v4 = not (p2 and v[p2.source]) and "Unknown" or p2.source
	local returnPath = WebTaskPage.getReturnPath(p)
	local v5 = not returnPath and "Unknown" or p
	counters.track("Requested", v4, v5)

	local function fail(p3): string -- 9 equivalent calls inferred from this helper
		counters.track("Failed", v4, v5, p3)
		return "Failed"
	end

	if returnPath == nil then
		return Promise.resolve(fail("UnknownPage")) -- inferred equivalent call
	elseif (data and data.isAvailable or isAvailable)() then
		if (data and data.isStudio or isStudio)() then
			return Promise.resolve(fail("Studio")) -- inferred equivalent call
		else
			local userId = getUserId()

			if userId == nil then
				return Promise.resolve(fail("NoUser")) -- inferred equivalent call
			else
				local linking = data and data.linking or linkingProtocol.default
				local fetchAuthTicket2 = data and data.fetchAuthTicket or fetchAuthTicket
				local v6 = {}
				v2 = v6

				local v7 = false
				local function release() -- 2 equivalent calls inferred from this helper
					if not v7 and v2 == v6 then
						v2 = nil
					end
				end
				local function releaseAfterNativeOpen()
					v7 = false
					release() -- inferred equivalent call
				end

				local delay = data and data.delay or Promise.delay
				local v8 = withTimeout(Promise.try(fetchAuthTicket2), 10, delay):andThen(function(p3: string)
					if getUserId() ~= userId then
						return fail("UserChanged") -- inferred equivalent call
					end

					local webTaskUri = buildWebTaskUri(buildLoginRedirectUrl(returnPath, p3, userId))
					v7 = true
					local v8 = Promise.try(function()
						return linking:openURL(webTaskUri)
					end)

					v8:finally(releaseAfterNativeOpen)
					delay(60):andThen(releaseAfterNativeOpen)
					return withTimeout(v8, 10, delay):andThen(function(flag: boolean)
						v7 = false

						if flag == true then
							counters.track("Opened", v4, p)
							return "Opened"
						end

						return fail("OpenFailed") -- inferred equivalent call
					end, function(p4)
						if isTimeout(p4) then -- inferred equivalent call
							counters.track("OpenUnconfirmed", v4, p)
							return "Ignored"
						end

						v7 = false
						return fail("OpenFailed") -- inferred equivalent call
					end)
				end, function(p3)
					return fail(isTimeout(p3) and "Timeout" or "TicketFailed") -- inferred equivalent call
				end):catch(function()
					return fail("OpenFailed") -- inferred equivalent call
				end):andThen(function(p3: string)
					release() -- inferred equivalent call
					return p3
				end)

				v8:finally(release)
				return v8
			end
		end
	else
		return Promise.resolve(fail("Unavailable")) -- inferred equivalent call
	end
end

return openWebTask
