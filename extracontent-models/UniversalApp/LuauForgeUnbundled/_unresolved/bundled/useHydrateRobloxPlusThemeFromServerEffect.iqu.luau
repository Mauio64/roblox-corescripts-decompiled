local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState

local module = require("@luauforge/bundled/eao")
local module2 = require("@luauforge/bundled/eqh")
local useRealtimeNamespace = module2.useRealtimeNamespace
local useRealtimeConnectionStateChanged = module2.useRealtimeConnectionStateChanged

local module3 = require("@luauforge/bundled/fQR")

local appAppLifecycleObserverService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppAppLifecycleObserverService

local module4 = require("@luauforge/bundled/fKY")
local module5 = require("@luauforge/bundled/fKW")
local module6 = require("@luauforge/bundled/fQV")
local module7 = require("@luauforge/bundled/fRb")
local module8 = require("@luauforge/bundled/fQv")
local systemThemeService = module8.GetSystemThemeService()

local fFlagSeedAccountThemeFromDisk = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagSeedAccountThemeFromDisk
local module9 = require("@luauforge/bundled/iqv")
local module10 = require("@luauforge/bundled/fKU")
local module11 = require("@luauforge/bundled/fQS")
local fFlagAppIconSelectionPage = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAppIconSelectionPage
local module12 = require("@luauforge/bundled/fQf")
local module13 = require("@luauforge/bundled/iqw")

local v5 = if module12 then require("@luauforge/bundled/fQc") else nil

local function selectDarkColorModeForSyncedTheme(colorThemeKey, p2)
	if p2 ~= module4.Halloween2026 or colorThemeKey == p2 or not module8.GetSystemThemeEnabled() then
		return
	end

	require("@luauforge/bundled/fQO")(require("@luauforge/bundled/fPZ").DeviceLevelThemeKey.Dark, {})
end

local function reportAccountThemeLapsed(p2, p3, p4, p5)
	if p5 or p2 == p3 or p2 == module4.Default or p2 ~= p4 then
		return
	end

	v5.reportThemeChanged(false, p3, v5.ThemeChangeReason.PlusLapsed)
end

local function getApplicableDeviceTheme(p2, p3)
	local themeKey = module6.getThemeKey()

	if themeKey == nil or module7.getThemeAccess(themeKey, p2, p3) ~= module7.ThemeAccess.Device then
		return nil
	end

	return themeKey
end

local v6 = if fFlagSeedAccountThemeFromDisk then require("@luauforge/bundled/fKZ") else nil

local module14 = require("@luauforge/bundled/fQZ")
local module15 = require("@luauforge/bundled/eqw")
local module16 = require("@luauforge/bundled/fQQ")
local module17 = require("@luauforge/bundled/fJg")

local v7 = if fFlagAppIconSelectionPage then require("@luauforge/bundled/iqx") else nil

local v8 = if module13 then require("@luauforge/bundled/iqy") else nil

local function useHydrateRobloxPlusThemeFromServerEffect()
	local userSettingsStore = module.UserSettings.getUserSettingsStore(false)
	local getHasRobloxSubscription = module3.RobloxSubscriptionSignals.get().getHasRobloxSubscription

	local v9 = module14()
	local v10 = module16()
	local canSeeExclusiveThemes = v10.canSeeExclusiveThemes
	local v11

	if module11 then
		local hasRobloxPlusSubscription = v10.hasRobloxPlusSubscription

		v11 = React.useCallback(function(p2)
			return hasRobloxPlusSubscription
		end, { hasRobloxPlusSubscription })
	else
		v11 = getHasRobloxSubscription
	end

	if module9 and not fFlagAppIconSelectionPage then
		React.useLayoutEffect(function()
			if systemThemeService then
				systemThemeService:setAppIcon("")
			end
		end, {})
	end

	if fFlagAppIconSelectionPage then
		local v12 = module17(function(p2)
			return p2.getShowAppIconSetting()
		end)

		v7(v9, useSignalState(getHasRobloxSubscription) == true, v12)
	end

	if fFlagSeedAccountThemeFromDisk then
		React.useLayoutEffect(function()
			if v9 <= 0 or not canSeeExclusiveThemes then
				return
			end

			local v12 = module5(false)

			if v12.getColorThemeKey(false) ~= module4.Default then
				return
			end

			local persistedAccountTheme = v6.getPersistedAccountTheme(v9)

			if persistedAccountTheme ~= nil and persistedAccountTheme ~= module4.Default then
				v12.setColorThemeKey(persistedAccountTheme)
			end
		end, { v9, canSeeExclusiveThemes })
	end

	local v13 = useSignalState((React.useMemo(function()
		return Signals.createComputed(function(p2)
			if v9 <= 0 or not v11(p2) then
				return nil
			end

			if canSeeExclusiveThemes then
				return userSettingsStore.getAndFetchAccountTheme(p2)
			end

			return nil
		end)
	end, { userSettingsStore, v11, v9, canSeeExclusiveThemes })))

	if fFlagSeedAccountThemeFromDisk then
		local v15 = useSignalState((React.useMemo(function()
			return Signals.createComputed(function(p2)
				return userSettingsStore.getAccountThemeStatus(p2)
			end)
		end, { userSettingsStore })))

		React.useEffect(function()
			if not (canSeeExclusiveThemes or module11) then
				return
			end

			if v13 == nil then
				if v9 > 0 and v15 == "Ready" then
					local v16 = if module12 then module5(false).getColorThemeKey(false) else nil

					local v17 = if module12 then v6.getPersistedAccountTheme(v9) else nil

					if module10 then
						local v18 = v11(false)
						local themeKey = module6.getThemeKey()

						if
							themeKey == nil
							or module7.getThemeAccess(themeKey, v18, not canSeeExclusiveThemes) ~= module7.ThemeAccess.Device
						then
							themeKey = nil
						end

						if themeKey ~= nil then
							module5(false).setColorThemeKey(themeKey)

							v6.setPersistedAccountTheme(v9, module4.Default)

							if
								not module12
								or getHasRobloxSubscription(false)
								or v16 == themeKey
								or v16 == module4.Default
							then
								return
							end

							if v16 ~= v17 then
								return
							end

							v5.reportThemeChanged(false, themeKey, v5.ThemeChangeReason.PlusLapsed)

							return
						end
					end

					module5(false).setColorThemeKey(module4.Default)
					v6.setPersistedAccountTheme(v9, module4.Default)

					if module12 then
						local default = module4.Default

						if not getHasRobloxSubscription(false) and v16 ~= default then
							if not (v16 ~= module4.Default and v16 == v17) then
								return
							end

							v5.reportThemeChanged(false, default, v5.ThemeChangeReason.PlusLapsed)
						end
					end
				end
			else
				local v16 = module5(false)
				local colorThemeKey = v16.getColorThemeKey(false)
				v16.setColorThemeKey(v13)

				if module10 then
					selectDarkColorModeForSyncedTheme(colorThemeKey, v13)
				end

				if v9 > 0 then
					v6.setPersistedAccountTheme(v9, v13)
				end
			end
		end, { v13, v15, v9, canSeeExclusiveThemes, v11, getHasRobloxSubscription })
	else
		React.useEffect(function()
			if not canSeeExclusiveThemes then
				return
			end

			if v13 ~= nil then
				local v14 = module5(false)
				local colorThemeKey = v14.getColorThemeKey(false)
				v14.setColorThemeKey(v13)

				if module10 then
					selectDarkColorModeForSyncedTheme(colorThemeKey, v13)
				end
			end
		end, { v13, v9, canSeeExclusiveThemes })
	end

	if module10 then
		local v14 = if module11 then v11(false) else useSignalState(getHasRobloxSubscription)
		React.useEffect(function()
			if v9 <= 0 or v14 or not canSeeExclusiveThemes then
				return
			end

			local themeKey = module6.getThemeKey()

			if themeKey == nil then
				return
			end

			local v15 = module5(false)
			local colorThemeKey = v15.getColorThemeKey(false)
			local themeKey2 = module6.getThemeKey()

			if
				themeKey2 == nil
				or module7.getThemeAccess(themeKey2, false, false) ~= module7.ThemeAccess.Device
			then
				themeKey2 = nil
			end

			if themeKey2 == nil then
				if colorThemeKey == themeKey then
					v15.setColorThemeKey(module4.Default)
				end
			elseif colorThemeKey == module4.Default then
				v15.setColorThemeKey(themeKey)
			end
		end, { v9, v14, canSeeExclusiveThemes })
	end

	local v14 = React.useCallback(function()
		if v9 <= 0 then
			return
		end

		if v11(false) and canSeeExclusiveThemes then
			userSettingsStore.fetchUserSettings()
		end
	end, { userSettingsStore, v11, canSeeExclusiveThemes, v9 })

	useRealtimeNamespace("UserSettingsChanged", function(p2)
		local settingsChanged = p2.SettingsChanged

		if settingsChanged and table.find(settingsChanged, "AccountTheme") then
			v14()
		end
	end, { v14 })

	useRealtimeConnectionStateChanged("UserSettingsChanged", function(p2, p3)
		if p2 == Enum.ConnectionState.Connected and p3 then
			v14()
		end
	end, { v14 })

	local v15 = module15(appAppLifecycleObserverService)
	React.useEffect(function()
		if v15 == nil or v15.OnUnhide == nil then
			return
		end

		local onUnhideConnection = v15.OnUnhide:Connect(v14)

		return function()
			onUnhideConnection:Disconnect()
		end
	end, { v15, v14 })

	if module13 then
		local isRobloxPlusUpsellEligible = v10.isRobloxPlusUpsellEligible
		local v17 = if module11 then v11(false) else nil
		v8(v9, getHasRobloxSubscription, canSeeExclusiveThemes, isRobloxPlusUpsellEligible, v17)
	end
end

return useHydrateRobloxPlusThemeFromServerEffect
