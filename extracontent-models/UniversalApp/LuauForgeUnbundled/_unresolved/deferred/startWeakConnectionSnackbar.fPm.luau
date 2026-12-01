local module = require("@luauforge/deferred/fNN")
local module2 = require("@luauforge/deferred/fNP")
local cloudPlayTelemetry = require("@luauforge/deferred/fOL").CloudPlayTelemetry
require("@luauforge/deferred/fOi")

local colorMode = module.Enums.ColorMode
local wifiSignalGood = module.Enums.IconName.WifiSignalGood

local dark = colorMode.Dark

local function startWeakConnectionSnackbar(instance, callback, callback2, callback3)
	local function telemetryContext()
		if callback3 then
			return (callback3())
		end

		return nil
	end

	local total = 0
	local lastTime = 0
	local thread = nil
	local v5 = true
	local flag = false

	local function cancelPendingCheck()
		if thread then
			task.cancel(thread)
			thread = nil
		end
	end

	local function joinWithoutCloudPlay()
		if flag then
			return
		end

		flag = true
		v5 = false

		if thread then
			task.cancel(thread)
			thread = nil
		end

		local logJoinWithoutCloudPlayAction = cloudPlayTelemetry.logJoinWithoutCloudPlayAction
		local v6 = if callback3 then callback3() else nil

		logJoinWithoutCloudPlayAction(v6, "confirm")
		callback2()
	end

	local function scheduleCheck()
		if thread then
			task.cancel(thread)
			thread = nil
		end

		if total == 0 then
			lastTime = os.clock()
		end

		local v6 = total >= 30 and 20 or 10
		thread = task.delay(v6, function()
			thread = nil

			if not (v5 and instance.IsConnectionWeak) then
				total = 0
				return
			end

			total += v6
			local v7 = callback()

			if v7 == nil then
				scheduleCheck()
				return
			end

			local v8 = total >= 30
			local v9 = if v8 then {
				kind = "snackbar",
				title = v7:Format("Feature.CloudClient.Label.StillWeakConnection"),
				icon = wifiSignalGood,
				actionText = v7:Format("Feature.CloudClient.Action.JoinWithoutCloudPlay"),
				onAction = joinWithoutCloudPlay,
				colorMode = dark
			} else {
				kind = "snackbar",
				title = v7:Format("Feature.CloudClient.Label.WeakConnection"),
				icon = wifiSignalGood,
				colorMode = dark
			}

			module2.displaySnackbar(v9, v8 and 10 or 4)
			local logWeakConnectionSnackbarShown = cloudPlayTelemetry.logWeakConnectionSnackbarShown
			local v10 = if callback3 then callback3() else nil

			logWeakConnectionSnackbarShown(
				v10,
				v8 and "still_weak" or "weak",
				(math.round(os.clock() - lastTime))
			)

			scheduleCheck()
		end)
	end

	local function onConnectionWeakChanged()
		if instance.IsConnectionWeak then
			if thread == nil and total == 0 then
				scheduleCheck()
			end
		else
			if thread then
				task.cancel(thread)
				thread = nil
			end

			total = 0
		end
	end

	if instance.IsConnectionWeak then
		scheduleCheck()
	end

	local isConnectionWeakChangedConnection = instance:GetPropertyChangedSignal("IsConnectionWeak"):Connect(onConnectionWeakChanged)

	return function()
		v5 = false

		if thread then
			task.cancel(thread)
			thread = nil
		end

		isConnectionWeakChangedConnection:Disconnect()
	end
end

return startWeakConnectionSnackbar
