local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local screenshotInFlight = require(script.Parent.screenshotInFlight)

local function hideAppUi(p)
	local v = {}
	local function hide(p2) -- 2 equivalent calls inferred from this helper
		if p2.Enabled then
			p2.Enabled = false
			table.insert(v, p2)
		end
	end

	local luaAppScreenGui = CoreGui:FindFirstChild("LuaAppScreenGui")

	if luaAppScreenGui ~= nil and luaAppScreenGui:IsA("ScreenGui") then
		hide(luaAppScreenGui) -- inferred equivalent call
	end

	if p ~= nil then
		for _, screenGui in CoreGui:GetChildren() do
			if screenGui:IsA("ScreenGui") and screenGui ~= p and screenGui.DisplayOrder >= p.DisplayOrder then
				hide(screenGui) -- inferred equivalent call
			end
		end
	end

	local mouseIconEnabled = UserInputService.MouseIconEnabled
	UserInputService.MouseIconEnabled = false

	return function()
		for _, v2 in v do
			if v2.Parent ~= nil then
				v2.Enabled = true
			end
		end

		UserInputService.MouseIconEnabled = mouseIconEnabled
	end
end

local function resumeOnce(finishNativeCapture)
	local thread = coroutine.running()
	local flag = false
	local flag2 = false
	local v = nil

	local function settle(...)
		if flag then
			return
		end

		flag = true

		if flag2 then
			task.defer(thread, ...)
		else
			v = table.pack(...)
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
		local v2 = v

		if v2 ~= nil then
			return table.unpack(v2, 1, v2.n)
		end

		flag2 = true
		return coroutine.yield()
	end

	return settle, stopWaiting, awaitResult
end

local function takeCoreGuiScreenshotAsync(screenshotReady, keepVisible, callback)
	local v = nil
	local connection = nil
	local heartbeatConnection = nil
	local v2 = nil
	local v3 = false

	local v4 = false

	local function finishNativeCapture() -- 2 equivalent calls inferred from this helper
		if not v3 then
			return
		end

		v3 = false
		screenshotInFlight.setInFlight(false)

		if v ~= nil then
			v()
		end

		if connection ~= nil then
			connection:Disconnect()
		end
	end

	local function throwIfCancelled() -- 2 equivalent calls inferred from this helper
		if callback ~= nil and callback() then
			error("The screenshot was cancelled")
		end
	end

	local success, result = pcall(function()
		if screenshotInFlight.isInFlight() then
			error("A screenshot is already being saved")
		end

		throwIfCancelled() -- inferred equivalent call
		v2 = hideAppUi(keepVisible)

		RunService.RenderStepped:Wait()
		throwIfCancelled() -- inferred equivalent call
		local settle, stopWaiting, awaitResult = resumeOnce(finishNativeCapture)
		v = stopWaiting
		connection = screenshotReady:Connect(function(p: string)
			finishNativeCapture() -- inferred equivalent call
			settle(p, nil)
		end)

		v3 = true
		screenshotInFlight.setInFlight(true)
		CoreGui:TakeScreenshot()

		if callback ~= nil then
			heartbeatConnection = RunService.Heartbeat:Connect(function()
				if callback() then
					v4 = true
					settle(nil, "The screenshot was cancelled")
				end
			end)
		end

		local v5, v6 = awaitResult()

		if type(v5) ~= "string" or v5 == "" then
			error((tostring(v6 or "Screenshot failed")))
		end

		return v5
	end)

	if not v4 then
		finishNativeCapture() -- inferred equivalent call
	end

	if heartbeatConnection ~= nil then
		heartbeatConnection:Disconnect()
	end

	if v2 ~= nil then
		v2()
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

	local keepVisible

	if data ~= nil then
		keepVisible = data.keepVisible
	end

	local v

	if data ~= nil then
		v = data.isCancelled
	end

	return takeCoreGuiScreenshotAsync(screenshotReady, keepVisible, v)
end

return captureScreenshotToShareableFileAsync
