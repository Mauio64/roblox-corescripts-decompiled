local CoreGui = game:GetService("CoreGui")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/React")
local ReactRoblox = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/ReactRoblox")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/Foundation")
local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/FocusNavigationUtils")
local ReactFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/ReactFocusNavigation")

local module6 = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/AccountSettingsEntryPoints/LeaveRobloxDialog")
local provider = FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider

local v5 = nil

local function unmount(p2): boolean
	if v5 ~= p2 then
		return false
	end

	v5 = nil
	p2.dispose()
	return true
end

return {
	show = function(p2, onCancel)
		local v6 = v5

		if v6 then
			local flag

			if v5 == v6 then
				v5 = nil
				v6.dispose()
				flag = true
			else
				flag = false
			end

			if flag then
				v6.onCancel()
			end
		end

		local accountSettingsLeaveRoblox = Instance.new("Folder")
		accountSettingsLeaveRoblox.Name = "AccountSettingsLeaveRoblox"
		accountSettingsLeaveRoblox.Parent = CoreGui

		local root = ReactRoblox.createRoot(accountSettingsLeaveRoblox)

		local focusNavigationService = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
		local v7 = {
			dispose = function()
				root:unmount()
				focusNavigationService:teardown()
				accountSettingsLeaveRoblox:Destroy()
			end,
			onCancel = onCancel
		}

		v5 = v7

		local function answer(callback)
			task.defer(function()
				local v8 = v7
				local flag

				if v5 == v8 then
					v5 = nil
					v8.dispose()
					flag = true
				else
					flag = false
				end

				if flag then
					callback()
				end
			end)
		end

		root:render(React.createElement(
			Foundation.FoundationProvider,
			{ colorMode = Foundation.Enums.ColorMode.Dark },
			{
				FocusNavigationProvider = React.createElement(
					ReactFocusNavigation.FocusNavigationContext.Provider,
					{ value = focusNavigationService },
					{
						FocusNavigationRegistryProvider = React.createElement(provider, nil, {
							LeaveRobloxDialog = React.createElement(module6, {
								onContinue = function()
									local v8 = p2
									task.defer(function()
										local v9 = v7
										local flag

										if v5 == v9 then
											v5 = nil
											v9.dispose()
											flag = true
										else
											flag = false
										end

										if flag then
											v8()
										end
									end)
								end,
								onCancel = function()
									local v8 = onCancel
									task.defer(function()
										local v9 = v7
										local flag

										if v5 == v9 then
											v5 = nil
											v9.dispose()
											flag = true
										else
											flag = false
										end

										if flag then
											v8()
										end
									end)
								end
							})
						})
					}
				)
			}
		))
	end,
	hide = function()
		local v6 = v5

		if v6 then
			local flag

			if v5 == v6 then
				v5 = nil
				v6.dispose()
				flag = true
			else
				flag = false
			end

			if flag then
				v6.onCancel()
			end
		end
	end
}
