return function()
	local success, result = pcall(function()
		local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
		return AppLifecycleObserverService.OnUnhide
	end)

	if success then
		return { OnUnhide = result }
	end

	return nil
end
