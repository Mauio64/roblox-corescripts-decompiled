local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/AppAttention/Signals")

local function defaultLifecycleObserver()
	local success, result = pcall(function()
		return game:GetService("AppLifecycleObserverService")
	end)

	if success then
		return { OnHide = result.OnHide, OnUnhide = result.OnUnhide }
	end

	return nil
end

local function defaultWindowFocus()
	local UserInputService = game:GetService("UserInputService")
	return {
		WindowFocusReleased = UserInputService.WindowFocusReleased,
		WindowFocused = UserInputService.WindowFocused
	}
end

local function createAppAttentionStore(options)
	local v5 = options or {}
	local lifecycleObserver = v5.lifecycleObserver or defaultLifecycleObserver()
	local v6 = v5.windowFocus

	if not v6 then
		local UserInputService = game:GetService("UserInputService")
		v6 = {
			WindowFocusReleased = UserInputService.WindowFocusReleased,
			WindowFocused = UserInputService.WindowFocused
		}
	end

	local signal, v7 = Signals.createSignal(false)
	local signal2, v8 = Signals.createSignal(false)

	local connections = {}

	if lifecycleObserver ~= nil then
		table.insert(connections, lifecycleObserver.OnHide:Connect(function()
			v7(true)
		end))

		table.insert(connections, lifecycleObserver.OnUnhide:Connect(function()
			v7(false)
		end))
	end

	table.insert(connections, v6.WindowFocusReleased:Connect(function()
		v8(true)
	end))

	table.insert(connections, v6.WindowFocused:Connect(function()
		v8(false)
	end))

	return {
		getIsHidden = signal,
		getIsUnfocused = signal2,
		getIsAway = function(p2)
			return signal(p2) or signal2(p2)
		end,
		dispose = function()
			for k, connection in connections do
				connection:Disconnect()
			end
		end
	}
end

return createAppAttentionStore
