local AvatarPreviewConstants = require(script.Parent.AvatarPreviewConstants)

local function runAndWaitForClusterComposition(object, callback, p: number?, callback2)
	local flag = false
	local v = false
	local thread = nil

	local function finish() -- 1 equivalent call inferred from this helper
		if flag then
			return
		end

		flag = true

		if thread then
			task.spawn(thread)
		end
	end

	local connection = object:Connect(finish)

	local success, result = pcall(function(): nil
		callback()
		return nil
	end)

	if success and not flag and (callback2 == nil or callback2()) then
		local thread2 = task.delay(p or AvatarPreviewConstants.ClusterCompositionTimeoutSeconds, function()
			v = true
			finish() -- inferred equivalent call
		end)

		thread = coroutine.running()
		coroutine.yield()

		if not v then
			task.cancel(thread2)
		end
	end

	connection:Disconnect()

	if not success then
		error(result, 0)
	end
end

return runAndWaitForClusterComposition
