local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local screenshotInFlight = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedUtilities/SduiSharedUtilities/ImageShare/screenshotInFlight")

local function hideAppUi(p2)
	local v5 = {}
	local function hide(p3)
		if p3.Enabled then
			p3.Enabled = false
			table.insert(v5, p3)
		end
	end

	local luaAppScreenGui = CoreGui:FindFirstChild("LuaAppScreenGui")

	if luaAppScreenGui ~= nil and luaAppScreenGui:IsA("ScreenGui") and luaAppScreenGui.Enabled then
		luaAppScreenGui.Enabled = false
		table.insert(v5, luaAppScreenGui)
	end

	if p2 ~= nil then
		for i, screenGui in CoreGui:GetChildren() do
			if not (screenGui:IsA("ScreenGui") and screenGui ~= p2 and screenGui.DisplayOrder >= p2.DisplayOrder and screenGui.Enabled) then
				continue
			end

			screenGui.Enabled = false
			table.insert(v5, screenGui)
		end
	end

	local mouseIconEnabled = UserInputService.MouseIconEnabled
	UserInputService.MouseIconEnabled = false

	return function()
		for k, v6 in v5 do
			if v6.Parent ~= nil then
				v6.Enabled = true
			end
		end

		UserInputService.MouseIconEnabled = mouseIconEnabled
	end
end

local function resumeOnce(finishNativeCapture)
	local thread = coroutine.running()
	local flag = false
	local flag2 = false
	local v5 = nil

	local function settle(...)
		if flag then
			return
		end

		flag = true

		if flag2 then
			task.defer(thread, ...)
		else
			v5 = table.pack(...)
		end
	end
	local thread2 = task.delay(10, function()
		finishNativeCapture()
		settle(nil, "Timed out waiting for the screenshot")
	end)
	local function stopWaiting()
		pcall(task.cancel, thread2)
	end
	local function awaitResult()
		local v6 = v5

		if v6 ~= nil then
			return table.unpack(v6, 1, v6.n)
		end

		flag2 = true
		return coroutine.yield()
	end

	return settle, stopWaiting, awaitResult
end

local function takeCoreGuiScreenshotAsync(object, p2, callback)
	local v5 = nil
	local connection = nil
	local heartbeatConnection = nil
	local v6 = nil
	local flag = false

	local v7 = false

	local function finishNativeCapture()
		if not flag then
			return
		end

		flag = false
		screenshotInFlight.setInFlight(false)

		if v5 ~= nil then
			v5()
		end

		if connection ~= nil then
			connection:Disconnect()
		end
	end

	local function throwIfCancelled()
		if callback ~= nil and callback() then
			error("The screenshot was cancelled")
		end
	end

	local success, result = pcall(function()
		if screenshotInFlight.isInFlight() then
			error("A screenshot is already being saved")
		end

		if callback ~= nil and callback() then
			error("The screenshot was cancelled")
		end

		v6 = hideAppUi(p2)

		RunService.RenderStepped:Wait()

		if callback ~= nil and callback() then
			error("The screenshot was cancelled")
		end

		local v8, v9, v10 = resumeOnce(finishNativeCapture)
		v5 = v9
		connection = object:Connect(function(p3)
			if flag then
				flag = false
				screenshotInFlight.setInFlight(false)

				if v5 ~= nil then
					v5()
				end

				if connection ~= nil then
					connection:Disconnect()
				end
			end

			v8(p3, nil)
		end)

		flag = true
		screenshotInFlight.setInFlight(true)
		CoreGui:TakeScreenshot()

		if callback ~= nil then
			heartbeatConnection = RunService.Heartbeat:Connect(function()
				if callback() then
					v7 = true
					v8(nil, "The screenshot was cancelled")
				end
			end)
		end

		local v11, v12 = v10()

		if type(v11) ~= "string" or v11 == "" then
			error((tostring(v12 or "Screenshot failed")))
		end

		return v11
	end)

	if not v7 and flag then
		flag = false
		screenshotInFlight.setInFlight(false)

		if v5 ~= nil then
			v5()
		end

		if connection ~= nil then
			connection:Disconnect()
		end
	end

	if heartbeatConnection ~= nil then
		heartbeatConnection:Disconnect()
	end

	if v6 ~= nil then
		v6()
	end

	if not success then
		error(result)
	end

	return result
end

local function captureScreenshotToShareableFileAsync(data)
	local screenshotReady

	if data == nil or data.screenshotReady == nil then
		screenshotReady = game.ScreenshotReady
	else
		screenshotReady = data.screenshotReady
	end

	local keepVisible = if data ~= nil then data.keepVisible else nil
	local v6 = if data ~= nil then data.isCancelled else nil
	return takeCoreGuiScreenshotAsync(screenshotReady, keepVisible, v6)
end

return captureScreenshotToShareableFileAsync
