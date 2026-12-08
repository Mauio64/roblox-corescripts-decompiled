local parent = script.Parent.Parent

require(script.Parent.captureSnapshotTree)
local CaptureType = require(parent.Enums.CaptureType)
local getCaptureObject = require(parent.Utils.getCaptureObject)
local storeFaceExpressions = require(script.Parent.storeFaceExpressions)
local storeFaceExpressions2 = storeFaceExpressions.storeFaceExpressions
local TriggerSourceType = require(parent.Enums.TriggerSourceType)
require(parent.Types)

local CaptureService = require(parent.Services.CaptureService)

local v = {}

local unixTimestampMillises = {}
local captureSavedInternalConnection = nil

local function stopListeningIfIdle() -- 2 equivalent calls inferred from this helper
	if #v == 0 and captureSavedInternalConnection ~= nil then
		captureSavedInternalConnection:Disconnect()
		captureSavedInternalConnection = nil
	end
end

local function isScreenshotSave(p, captureObject): boolean -- 1 equivalent call inferred from this helper
	if captureObject == nil then
		return p.type == CaptureType.Screenshot
	end

	return captureObject.CaptureType == Enum.CaptureType.Screenshot
end

local function onCaptureSaved(p, p2)
	if p2 ~= TriggerSourceType.UserSave then
		return
	end

	local captureObject = getCaptureObject(p)

	if not (isScreenshotSave(p, captureObject) and #v ~= 0) then -- inferred equivalent call
		return
	end

	local captureTime

	if captureObject ~= nil then
		captureTime = captureObject.CaptureTime
	end

	local v2 = nil

	if captureTime == nil then
		v2 = 1
	else
		local unixTimestampMillis = captureTime.UnixTimestampMillis
		local v3 = nil

		for _, v4 in unixTimestampMillises do
			if not (math.abs(unixTimestampMillis - v4) <= 1000) then
				continue
			end

			if v3 ~= nil then
				return
			end

			v3 = v4
		end

		for k, v4 in v do
			if v4.listenedAtMs == v3 then
				v2 = k
				break
			end
		end
	end

	if v2 == nil then
		return
	end

	local v3 = table.remove(v, v2)
	stopListeningIfIdle() -- inferred equivalent call
	v3.takeScreenshot(captureObject)
end

local function waitForScreenshot(settleScreenshot)
	local unixTimestampMillis = DateTime.now().UnixTimestampMillis
	local v2 = unixTimestampMillis - 10000 - 2000

	for i = #unixTimestampMillises, 1, -1 do
		if unixTimestampMillises[i] < v2 then
			table.remove(unixTimestampMillises, i)
		end
	end

	table.insert(unixTimestampMillises, unixTimestampMillis)
	table.insert(v, { takeScreenshot = settleScreenshot, listenedAtMs = unixTimestampMillis })

	if captureSavedInternalConnection == nil then
		captureSavedInternalConnection = CaptureService.CaptureSavedInternal:Connect(onCaptureSaved)
	end
end

local function stopWaitingForScreenshot(settleScreenshot): boolean
	for k, v2 in v do
		if v2.takeScreenshot == settleScreenshot then
			table.remove(v, k)
			stopListeningIfIdle() -- inferred equivalent call
			return true
		end
	end

	return false
end

local function destroyRoots(object) -- 4 equivalent calls inferred from this helper
	for _, v2 in object:GetRoots() do
		v2:Destroy()
	end
end

local function attachToScreenshot(object, p)
	local success, result = pcall(function()
		for _, v2 in object:GetRoots() do
			storeFaceExpressions2(v2)
		end

		CaptureService:AttachSnapshotAsync(p, object, {})
	end)

	if not success then
		warn("AttachSnapshotAsync failed with error:", result)
	end

	destroyRoots(object) -- inferred equivalent call
end

return {
	listen = function()
		local flag = false
		local v2 = nil
		local flag2 = false
		local v3 = nil

		local function saveWhenReady()
			local v4 = v3

			if not flag or not flag2 or v4 == nil then
				return
			end

			v3 = nil
			local v5 = v2

			if v5 ~= nil then
				task.spawn(attachToScreenshot, v4, v5)
				return
			end

			destroyRoots(v4) -- inferred equivalent call
		end

		local function settleScreenshot(p) -- 1 equivalent call inferred from this helper
			if flag then
				return
			end

			flag = true
			v2 = p
			local v4 = v3

			if flag and flag2 then
				if v4 == nil then
					return
				end

				v3 = nil
				local v5 = v2

				if v5 == nil then
					destroyRoots(v4) -- inferred equivalent call
				else
					task.spawn(attachToScreenshot, v4, v5)
				end
			end
		end

		waitForScreenshot(settleScreenshot)

		task.delay(10, function()
			if stopWaitingForScreenshot(settleScreenshot) then
				if not flag2 or v3 ~= nil then
					warn(`Screenshot was not saved within {10}s; dropping its 3D snapshot`)
				end

				settleScreenshot(nil) -- inferred equivalent call
			end
		end)

		return {
			attach = function(p)
				if flag2 then
					return
				end

				flag2 = true
				v3 = p
				local v4 = v3

				if flag and flag2 then
					if v4 == nil then
						return
					end

					v3 = nil
					local v5 = v2

					if v5 == nil then
						destroyRoots(v4) -- inferred equivalent call
					else
						task.spawn(attachToScreenshot, v4, v5)
					end
				end
			end
		}
	end,
	SCREENSHOT_SAVE_TIMEOUT_SECONDS = 10
}
