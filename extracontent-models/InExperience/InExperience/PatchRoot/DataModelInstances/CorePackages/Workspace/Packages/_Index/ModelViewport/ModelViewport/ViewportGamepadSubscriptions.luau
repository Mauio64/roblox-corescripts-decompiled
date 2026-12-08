local ContextActionService = game:GetService("ContextActionService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ViewportGamepadSubscriptions = {}

function ViewportGamepadSubscriptions.isGamepadEnabled()
	return UserInputService.GamepadEnabled
end

function ViewportGamepadSubscriptions.connectGamepadEnabledChanged(callback)
	return UserInputService:GetPropertyChangedSignal("GamepadEnabled"):Connect(function()
		callback(UserInputService.GamepadEnabled)
	end)
end

function ViewportGamepadSubscriptions.bindCoreAction(p: string, callback, list)
	ContextActionService:BindCoreAction(p, callback, false, table.unpack(list))
end

function ViewportGamepadSubscriptions.unbindCoreAction(p: string)
	ContextActionService:UnbindCoreAction(p)
end

function ViewportGamepadSubscriptions.connectRenderStepped(onRenderStepped)
	return RunService.RenderStepped:Connect(onRenderStepped)
end

return ViewportGamepadSubscriptions
