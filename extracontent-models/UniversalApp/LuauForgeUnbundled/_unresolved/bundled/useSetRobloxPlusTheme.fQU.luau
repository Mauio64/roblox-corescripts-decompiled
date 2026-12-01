local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
require("@luauforge/bundled/fKY")
local logger = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChatNetworking/Loggers").Logger
local module = require("@luauforge/bundled/eao")

local module2 = require("@luauforge/bundled/fKW")
local module3 = require("@luauforge/bundled/fQV")
local module4 = require("@luauforge/bundled/fQc")

local fFlagSeedAccountThemeFromDisk = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagSeedAccountThemeFromDisk
local module5 = require("@luauforge/bundled/fQf")

local v5 = if fFlagSeedAccountThemeFromDisk then require("@luauforge/bundled/fKZ") else nil

local module6 = require("@luauforge/bundled/fQZ")

local function reportThemeChanged(p2, p3, p4, p5)
	if p2 == p3 then
		return
	end

	local success, result = pcall(function()
		local reportThemeChanged2 = module4.reportThemeChanged

		local v8 = if p5 then p5.reason else module4.ThemeChangeReason.UserSelected
		local v9 = if p5 then p5.purchaseFlowUuid else nil
		reportThemeChanged2(not p4, p2, v8, v9)
	end)

	if not success then
		logger:warning("[RobloxPlusTheme] Failed to report the theme change: " .. tostring(result))
	end
end

local function useSetRobloxPlusTheme()
	if not fFlagSeedAccountThemeFromDisk then
		return React.useCallback(function(p2, p3, p4)
			local v6 = module2(false)

			if v6.getWriteStatus(false) == "Pending" then
				return
			end

			if p3 then
				local v7 = if module5 then v6.getColorThemeKey(false) else nil

				module3.setThemeKey(p2)
				v6.setColorThemeKey(p2)

				if module5 then
					if p2 == v7 then
						return
					end

					local success, result = pcall(function()
						local reportThemeChanged2 = module4.reportThemeChanged

						local v10 = if p4 then p4.reason else module4.ThemeChangeReason.UserSelected
						local v11 = if p4 then p4.purchaseFlowUuid else nil
						reportThemeChanged2(not p3, p2, v10, v11)
					end)

					if not success then
						logger:warning("[RobloxPlusTheme] Failed to report the theme change: " .. tostring(result))
					end
				end
			else
				local colorThemeKey = v6.getColorThemeKey(false)
				v6.setColorThemeKey(p2)
				v6.setWriteStatus("Pending")

				module.UserSettings.getUserSettingsStore(false).updateAccountTheme(p2):andThen(function()
					v6.setWriteStatus("Idle")

					if module5 then
						local v7 = p2
						local v8 = p3
						local v9 = p4

						if v7 == colorThemeKey then
							return
						end

						local success, result = pcall(function()
							local reportThemeChanged2 = module4.reportThemeChanged

							local v12 = if v9 then v9.reason else module4.ThemeChangeReason.UserSelected
							local v13 = if v9 then v9.purchaseFlowUuid else nil
							reportThemeChanged2(not v8, v7, v12, v13)
						end)

						if not success then
							logger:warning("[RobloxPlusTheme] Failed to report the theme change: " .. tostring(result))
						end
					end
				end):catch(function(p5)
					v6.setColorThemeKey(colorThemeKey)
					v6.setWriteStatus("Error")
					logger:warning("[RobloxPlusTheme] Failed to persist account theme " .. p2 .. ": " .. tostring(p5))
				end)
			end
		end, {})
	end

	local v6 = module6()

	return React.useCallback(function(p2, p3, p4)
		local v7 = module2(false)

		if v7.getWriteStatus(false) == "Pending" then
			return
		end

		if p3 then
			local v8 = if module5 then v7.getColorThemeKey(false) else nil

			module3.setThemeKey(p2)
			v7.setColorThemeKey(p2)

			if module5 then
				if p2 == v8 then
					return
				end

				local success, result = pcall(function()
					local reportThemeChanged2 = module4.reportThemeChanged

					local v11 = if p4 then p4.reason else module4.ThemeChangeReason.UserSelected
					local v12 = if p4 then p4.purchaseFlowUuid else nil
					reportThemeChanged2(not p3, p2, v11, v12)
				end)

				if not success then
					logger:warning("[RobloxPlusTheme] Failed to report the theme change: " .. tostring(result))
				end
			end
		else
			local colorThemeKey = v7.getColorThemeKey(false)
			v7.setColorThemeKey(p2)
			v7.setWriteStatus("Pending")

			v5.setPersistedAccountTheme(v6, p2)

			module.UserSettings.getUserSettingsStore(false).updateAccountTheme(p2):andThen(function()
				v7.setWriteStatus("Idle")

				if module5 then
					local v8 = p2
					local v9 = p3
					local v10 = p4

					if v8 == colorThemeKey then
						return
					end

					local success, result = pcall(function()
						local reportThemeChanged2 = module4.reportThemeChanged

						local v13 = if v10 then v10.reason else module4.ThemeChangeReason.UserSelected
						local v14 = if v10 then v10.purchaseFlowUuid else nil
						reportThemeChanged2(not v9, v8, v13, v14)
					end)

					if not success then
						logger:warning("[RobloxPlusTheme] Failed to report the theme change: " .. tostring(result))
					end
				end
			end):catch(function(p5)
				v7.setColorThemeKey(colorThemeKey)
				v7.setWriteStatus("Error")
				v5.setPersistedAccountTheme(v6, colorThemeKey)
				logger:warning("[RobloxPlusTheme] Failed to persist account theme " .. p2 .. ": " .. tostring(p5))
			end)
		end
	end, { v6 })
end

return useSetRobloxPlusTheme
