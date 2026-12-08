local parent = script:FindFirstAncestor("AppAttention").Parent
local Signals = require(parent.Signals)

local function defaultLifecycleObserver()
	local success, result = pcall(function()
		return game:GetService("AppLifecycleObserverService")
	end)

	if success then
		return { OnHide = result.OnHide, OnUnhide = result.OnUnhide }
	end

	return nil
end

local function defaultWindowFocus() -- 1 equivalent call inferred from this helper
	local UserInputService = game:GetService("UserInputService")
	return {
		WindowFocusReleased = UserInputService.WindowFocusReleased,
		WindowFocused = UserInputService.WindowFocused
	}
end

local function createAppAttentionStore(options)
	local v = options or {}
	local lifecycleObserver = v.lifecycleObserver or defaultLifecycleObserver()
	local v2 = v.windowFocus or defaultWindowFocus() -- inferred equivalent call

	local signal, v3 = Signals.createSignal(false)
	local signal2, v4 = Signals.createSignal(false)

	local connections = {}

	if lifecycleObserver ~= nil then
		table.insert(connections, lifecycleObserver.OnHide:Connect(function()
			v3(true)
		end))

		table.insert(connections, lifecycleObserver.OnUnhide:Connect(function()
			v3(false)
		end))
	end

	table.insert(connections, v2.WindowFocusReleased:Connect(function()
		v4(true)
	end))

	table.insert(connections, v2.WindowFocused:Connect(function()
		v4(false)
	end))

	return {
		getIsHidden = signal,
		getIsUnfocused = signal2,
		getIsAway = function(p)
			return signal(p) or signal2(p)
		end,
		dispose = function()
			for _, connection in connections do
				connection:Disconnect()
			end
		end
	}
end

return createAppAttentionStore
