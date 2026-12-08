local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/React")

local EdpVideoBlockingConfig = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/EdpVideoBlockingConfig")
local VideoPlaybackCoordinator = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/VideoPlaybackCoordinator")
local useCanDevicePlayVideoPreview = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/useCanDevicePlayVideoPreview")

local v5 = EdpVideoBlockingConfig.enableManufacturerDeny == true
	or EdpVideoBlockingConfig.enableDeviceDeny == true
	or EdpVideoBlockingConfig.enableMaxMemoryDeny == true
	or EdpVideoBlockingConfig.enableAvailableRamDeny == true

local function useExclusiveVideoPlayback(p2, p3, p4, p5)
	local v6 = useCanDevicePlayVideoPreview(EdpVideoBlockingConfig, "", p3)

	local v7 = React.useMemo(function(): boolean
		if v5 and p4 and p2 then
			return not v6()
		end

		return false
	end, { p4, p2, v6 })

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
	local v8 = p2 and not v7
	React.useEffect(function()
		if v8 then
			setState2(function(p6)
				if p6 == p5 then
					return p6
				end

				return nil
			end)
		else
			setState2(nil)
		end
	end, { v8, p5 })

	local v9 = React.useCallback(function()
		setState2(p5)
	end, { p5 })
	local v10 = v8 and state2 ~= p5
	local state3, setState3 = React.useState(false)

	React.useEffect(function()
		if v10 then
			return VideoPlaybackCoordinator.acquireExclusivePlayback("ExclusiveVideoPlayback", setState3)
		end

		setState3(false)
		return nil
	end, { v10 })

	return v10 and state3 and state, v9
end

return useExclusiveVideoPlayback
