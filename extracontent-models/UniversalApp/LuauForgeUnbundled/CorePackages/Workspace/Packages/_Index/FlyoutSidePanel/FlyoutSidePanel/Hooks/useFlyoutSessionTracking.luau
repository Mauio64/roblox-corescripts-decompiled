local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/React")
local useDrawerVisible = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/Drawer").Hooks.useDrawerVisible
local useRoactService = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/RobloxAppHooks").useRoactService
local appSessionService = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/RoactServiceTags").AppSessionService
local level2b = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/RobloxAppSessionization").SessionType.StructuralIdentifier.Level2b

local function setFlyoutSession(object)
	if object:SessionExists(level2b) and not object:SessionExists("flyout") then
		object:SetSession(level2b, "flyout", "Flyout")
	end
end

local function removeFlyoutSession(object)
	if object:SessionExists("flyout") then
		object:RemoveSession("flyout")
	end
end

local function useFlyoutSessionTracking()
	local v5 = useDrawerVisible()
	local v6 = useRoactService(appSessionService)

	React.useLayoutEffect(function()
		if v6 == nil then
			return
		end

		local v7 = v6

		if v5 then
			if v7:SessionExists(level2b) and not v7:SessionExists("flyout") then
				v7:SetSession(level2b, "flyout", "Flyout")
			end

			local sessionChangedSignalConnection

			if typeof(v7) == "Instance" or v7.SessionChangedSignal == nil then
				sessionChangedSignalConnection = nil
			else
				sessionChangedSignalConnection = v7.SessionChangedSignal:connect(function(p2)
					if p2 ~= "flyout" then
						local v8 = v7

						if v8:SessionExists(level2b) and not v8:SessionExists("flyout") then
							v8:SetSession(level2b, "flyout", "Flyout")
						end
					end
				end)
			end

			return function()
				if sessionChangedSignalConnection ~= nil then
					sessionChangedSignalConnection:disconnect()
				end

				local v8 = v7

				if v8:SessionExists("flyout") then
					v8:RemoveSession("flyout")
				end
			end
		elseif v7:SessionExists("flyout") then
			v7:RemoveSession("flyout")
		end
	end, { v5, v6 })
end

return useFlyoutSessionTracking
