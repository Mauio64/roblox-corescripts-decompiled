local MemStorageService = game:GetService("MemStorageService")

local experienceService = require("@luauforge/bundled/cgK").ExperienceService
local pioneerLeaveReason = require("@luauforge/bundled/gqu").PioneerLeaveReason
local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagPioneerLeaveOnInExpFaeDownAge = SharedFlags.FFlagPioneerLeaveOnInExpFaeDownAge
local fFlagPioneerLeaveLogsOut = SharedFlags.FFlagPioneerLeaveLogsOut

local module2 = require("@luauforge/bundled/gDN")

local module3 = require("@luauforge/bundled/gDL")
local module4 = require("@luauforge/bundled/gob")
local module5 = require("@luauforge/bundled/fQv")
local Models = require("@game/CorePackages/Packages/_Index/RoduxUsers/RoduxUsers/Models")
local module7 = require("@luauforge/bundled/gDO")

local v5 = {}

local v6 = false

local blockedReason = nil
local v7 = {}

local joinDenial = nil
local v8 = {}

local count = 0

local v9 = false
local v10 = {}

local v11 = "None"
local v12 = {}

local function armDarkThemeOverride()
	MemStorageService:Fire(module4.ThemeUpdate, "dark")
	module5.SetDarkThemeOverride()
end

local function blockJoin(reason)
	v6 = true
	blockedReason = reason

	for k, callback in table.clone(v7) do
		xpcall(callback, function(p2)
			warn("PioneerPostAuthExperienceLifecycle blocked listener failed: " .. tostring(p2))
		end, reason)
	end
end

local function consumeJoinBlocked()
	if not fFlagPioneerLeaveOnInExpFaeDownAge then
		return
	end

	local v13 = experienceService:ConsumePendingExperienceLeaveWithReason()

	if not v13 or v13.reason ~= pioneerLeaveReason.AccountUnder13 then
		return
	end

	blockJoin(v13.reason)
end

local function requestLogout()
	v6 = true
	v11 = "Requested"

	for k, callback in table.clone(v12) do
		xpcall(callback, function(p2)
			warn("PioneerPostAuthExperienceLifecycle logout listener failed: " .. tostring(p2))
		end)
	end
end

local function consumePendingLeave()
	local v13 = experienceService:ConsumePendingExperienceLeaveWithReason()

	if not v13 then
		return
	end

	if v13.reason == pioneerLeaveReason.Logout then
		requestLogout()
	elseif fFlagPioneerLeaveOnInExpFaeDownAge and v13.reason == pioneerLeaveReason.AccountUnder13 then
		blockJoin(v13.reason)
	end
end

function v5.getBlockedReason()
	return blockedReason
end

function v5.onBlocked(p2)
	table.insert(v7, p2)

	return function()
		local index = table.find(v7, p2)

		if index then
			table.remove(v7, index)
		end
	end
end

function v5.hasKickedOffJoin()
	return v6
end

function v5.markJoinKickedOff()
	v6 = true
	v9 = false
end

function v5.clearJoinKickedOff()
	v6 = false
end

function v5.isRejoinPending()
	return v9
end

function v5.restoreRejoinPending()
	v9 = true
end

function v5.onRejoinPending(p2)
	table.insert(v10, p2)

	return function()
		local index = table.find(v10, p2)

		if index then
			table.remove(v10, index)
		end
	end
end

function v5.takeLogoutRequest(): boolean
	if v11 ~= "Requested" then
		return false
	end

	v11 = "Dispatched"
	return true
end

function v5.onLandingPageShown()
	if v11 == "Dispatched" then
		v11 = "SignedOut"
	end

	if module3 then
		if joinDenial ~= nil or blockedReason ~= nil then
			v11 = "SignedOut"
		end

		joinDenial = nil
		blockedReason = nil
		count += 1
	end
end

function v5.getSignInGeneration()
	return count
end

function v5.denyJoin(p2, p3): boolean
	if p3 ~= count then
		return false
	end

	joinDenial = p2

	for k, callback in table.clone(v8) do
		xpcall(callback, function(p4)
			warn("PioneerPostAuthExperienceLifecycle join denial listener failed: " .. tostring(p4))
		end, p2)
	end

	return true
end

function v5.getJoinDenial()
	return joinDenial
end

function v5.onJoinDenied(p2)
	table.insert(v8, p2)

	return function()
		local index = table.find(v8, p2)

		if index then
			table.remove(v8, index)
		end
	end
end

function v5.beginBlockedLogout(): boolean
	if v11 ~= "None" then
		return false
	end

	v6 = true
	v9 = false
	v11 = "Dispatched"
	return true
end

function v5.onLogoutRequested(p2)
	table.insert(v12, p2)

	return function()
		local index = table.find(v12, p2)

		if index then
			table.remove(v12, index)
		end
	end
end

local function requestRejoin()
	if blockedReason ~= nil or fFlagPioneerLeaveLogsOut and v11 ~= "None" or module3 and v11 ~= "None" then
		return
	end

	v9 = true

	for k, callback in table.clone(v10) do
		xpcall(callback, function(p2)
			warn("PioneerPostAuthExperienceLifecycle rejoin listener failed: " .. tostring(p2))
		end)
	end
end

function v5.onMount()
	MemStorageService:Fire(module4.ThemeUpdate, "dark")
	module5.SetDarkThemeOverride()

	if module3 and v11 == "SignedOut" then
		v11 = "None"
		v6 = false
		v9 = false
	end

	if fFlagPioneerLeaveLogsOut then
		if v11 == "SignedOut" then
			v11 = "None"
			v6 = false
			v9 = false
		end

		local v13 = experienceService:ConsumePendingExperienceLeaveWithReason()

		if not v13 then
			return
		end

		if v13.reason == pioneerLeaveReason.Logout then
			requestLogout()
		elseif fFlagPioneerLeaveOnInExpFaeDownAge and v13.reason == pioneerLeaveReason.AccountUnder13 then
			blockJoin(v13.reason)
		end
	else
		if not fFlagPioneerLeaveOnInExpFaeDownAge then
			return
		end

		local v13 = experienceService:ConsumePendingExperienceLeaveWithReason()

		if v13 then
			if v13.reason ~= pioneerLeaveReason.AccountUnder13 then
				return
			end

			blockJoin(v13.reason)
		end
	end
end

function v5.onExperienceJoin(p2)
	module7(p2, Models.fromLocalStorage().userId)
end

function v5.onExperienceLeave()
	MemStorageService:Fire(module4.ThemeUpdate, "dark")
	module5.SetDarkThemeOverride()

	if fFlagPioneerLeaveLogsOut then
		local v13 = experienceService:ConsumePendingExperienceLeaveWithReason()

		if v13 then
			if v13.reason == pioneerLeaveReason.Logout then
				requestLogout()
			elseif
				fFlagPioneerLeaveOnInExpFaeDownAge
				and v13.reason == pioneerLeaveReason.AccountUnder13
			then
				blockJoin(v13.reason)
			end
		end
	elseif fFlagPioneerLeaveOnInExpFaeDownAge then
		local v13 = experienceService:ConsumePendingExperienceLeaveWithReason()

		if v13 and v13.reason == pioneerLeaveReason.AccountUnder13 then
			blockJoin(v13.reason)
		end
	end

	if module2 then
		requestRejoin()
	end
end

function v5.connect(p2)
	local connection = experienceService:RegisterForExperienceJoin(function()
		v5.onExperienceJoin(p2)
	end)
	local connection2 = experienceService:RegisterForExperienceLeave(function()
		v5.onExperienceLeave()
	end)

	return function()
		if connection then
			connection:Disconnect()
		end

		if connection2 then
			connection2:Disconnect()
		end
	end
end

return v5
