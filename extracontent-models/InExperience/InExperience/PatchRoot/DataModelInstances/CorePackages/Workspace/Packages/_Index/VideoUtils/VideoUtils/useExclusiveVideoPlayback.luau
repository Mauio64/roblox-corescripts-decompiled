local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")

local parent = script:FindFirstAncestor("VideoUtils").Parent

local React = require(parent.React)

local EdpVideoBlockingConfig = require(script.Parent.EdpVideoBlockingConfig)
local VideoPlaybackCoordinator = require(script.Parent.VideoPlaybackCoordinator)
local useCanDevicePlayVideoPreview = require(script.Parent.useCanDevicePlayVideoPreview)

local v = EdpVideoBlockingConfig.enableManufacturerDeny == true
	or EdpVideoBlockingConfig.enableDeviceDeny == true
	or EdpVideoBlockingConfig.enableMaxMemoryDeny == true
	or EdpVideoBlockingConfig.enableAvailableRamDeny == true

local function useExclusiveVideoPlayback(flag: boolean, p: string, flag2: boolean, p2: string?)
	local v2 = useCanDevicePlayVideoPreview(EdpVideoBlockingConfig, "", p)

	local v3 = React.useMemo(function(): boolean
		if v and flag2 and flag then
			return not v2()
		end

		return false
	end, { flag2, flag, v2 })

	local state, setState = React.useState(true)
	React.useEffect(function()
		local onHideConnection = AppLifecycleObserverService.OnHide:Connect(function()
			setState(false)
		end)
		local onUnhideConnection = AppLifecycleObserverService.OnUnhide:Connect(function()
			setState(true)
		end)

		return function()
			onHideConnection:Disconnect()
			onUnhideConnection:Disconnect()
		end
	end, {})

	local state2, setState2 = React.useState(nil)
	local v4 = flag and not v3
	React.useEffect(function()
		if v4 then
			setState2(function(p3: string?)
				return if p3 == p2 then p3 else nil
			end)
		else
			setState2(nil)
		end
	end, { v4, p2 })

	local v5 = React.useCallback(function()
		setState2(p2)
	end, { p2 })
	local v6 = v4 and state2 ~= p2
	local state3, setState3 = React.useState(false)

	React.useEffect(function()
		if v6 then
			return VideoPlaybackCoordinator.acquireExclusivePlayback("ExclusiveVideoPlayback", setState3)
		end

		setState3(false)
		return nil
	end, { v6 })

	return v6 and state3 and state, v5
end

return useExclusiveVideoPlayback
