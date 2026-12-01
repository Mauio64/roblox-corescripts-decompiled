local parent = script:FindFirstAncestor("FlyoutSidePanel").Parent

local React = require(parent.React)
local Drawer = require(parent.Drawer)
local useDrawerVisible = Drawer.Hooks.useDrawerVisible
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useRoactService = RobloxAppHooks.useRoactService
local RoactServiceTags = require(parent.RoactServiceTags)
local AppSessionService = RoactServiceTags.AppSessionService
local RobloxAppSessionization = require(parent.RobloxAppSessionization)
local Level2b = RobloxAppSessionization.SessionType.StructuralIdentifier.Level2b

local function setFlyoutSession(object) -- 2 equivalent calls inferred from this helper
	if object:SessionExists(Level2b) and not object:SessionExists("flyout") then
		object:SetSession(Level2b, "flyout", "Flyout")
	end
end

local function removeFlyoutSession(object) -- 2 equivalent calls inferred from this helper
	if object:SessionExists("flyout") then
		object:RemoveSession("flyout")
	end
end

local function useFlyoutSessionTracking()
	local v = useDrawerVisible()
	local v2 = useRoactService(AppSessionService)

	React.useLayoutEffect(function()
		if v2 == nil then
			return
		end

		local v3 = v2

		if v then
			setFlyoutSession(v3) -- inferred equivalent call
			local sessionChangedSignalConnection

			if typeof(v3) == "Instance" or v3.SessionChangedSignal == nil then
				sessionChangedSignalConnection = nil
			else
				sessionChangedSignalConnection = v3.SessionChangedSignal:connect(function(p)
					if p ~= "flyout" then
						setFlyoutSession(v3) -- inferred equivalent call
					end
				end)
			end

			return function()
				if sessionChangedSignalConnection ~= nil then
					sessionChangedSignalConnection:disconnect()
				end

				removeFlyoutSession(v3) -- inferred equivalent call
			end
		end

		removeFlyoutSession(v3) -- inferred equivalent call
	end, { v, v2 })
end

return useFlyoutSessionTracking
