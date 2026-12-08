local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState

local module = require("@luauforge/bundled/ekv")
local module2 = require("@luauforge/bundled/eAq")
local useRealtimeNamespace = module2.useRealtimeNamespace
local useRealtimeConnectionStateChanged = module2.useRealtimeConnectionStateChanged

local module3 = require("@luauforge/bundled/fWC")

local appAppLifecycleObserverService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppAppLifecycleObserverService

local module4 = require("@luauforge/bundled/fQG")
local module5 = require("@luauforge/bundled/fQE")
local module6 = require("@luauforge/bundled/fWG")
local module7 = require("@luauforge/bundled/fWM")
local module8 = require("@luauforge/bundled/fWg")
local systemThemeService = module8.GetSystemThemeService()

local fFlagSeedAccountThemeFromDisk = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagSeedAccountThemeFromDisk
local module9 = require("@luauforge/bundled/iyl")
local module10 = require("@luauforge/bundled/fWD")
local fFlagAppIconSelectionPage = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAppIconSelectionPage
local module11 = require("@luauforge/bundled/fVR")
local module12 = require("@luauforge/bundled/iym")

local v5 = if module11 then require("@luauforge/bundled/fVO") else nil

local function selectDarkColorModeForSyncedTheme(colorThemeKey, p2)
	if p2 ~= module4.Halloween2026 or colorThemeKey == p2 or not module8.GetSystemThemeEnabled() then
		return
	end

	require("@luauforge/bundled/fWz")(require("@luauforge/bundled/fVL").DeviceLevelThemeKey.Dark, {})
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

local v6 = if fFlagSeedAccountThemeFromDisk then require("@luauforge/bundled/fQH") else nil

local module13 = require("@luauforge/bundled/fWK")
local module14 = require("@luauforge/bundled/eAF")
local module15 = require("@luauforge/bundled/fWB")
local module16 = require("@luauforge/bundled/fOP")

local v7 = if fFlagAppIconSelectionPage then require("@luauforge/bundled/iyn") else nil

local v8 = if module12 then require("@luauforge/bundled/iyo") else nil

local function useHydrateRobloxPlusThemeFromServerEffect()
	local userSettingsStore = module.UserSettings.getUserSettingsStore(false)
	local getHasRobloxSubscription = module3.RobloxSubscriptionSignals.get().getHasRobloxSubscription

	local v9 = module13()
	local v10 = module15()
	local canSeeExclusiveThemes = v10.canSeeExclusiveThemes
	local v11

	if module10 then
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
		local v12 = module16(function(p2)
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
			if not (canSeeExclusiveThemes or module10) then
				return
			end

			if v13 == nil then
				if v9 > 0 and v15 == "Ready" then
					local v16 = if module11 then module5(false).getColorThemeKey(false) else nil

					local v17 = if module11 then v6.getPersistedAccountTheme(v9) else nil

					local v18 = v11(false)
					local themeKey = module6.getThemeKey()

					if
						themeKey == nil
						or module7.getThemeAccess(themeKey, v18, not canSeeExclusiveThemes) ~= module7.ThemeAccess.Device
					then
						themeKey = nil
					end

					if themeKey == nil then
						module5(false).setColorThemeKey(module4.Default)
						v6.setPersistedAccountTheme(v9, module4.Default)

						if module11 then
							local default = module4.Default

							if not getHasRobloxSubscription(false) and v16 ~= default then
								if not (v16 ~= module4.Default and v16 == v17) then
									return
								end

								v5.reportThemeChanged(false, default, v5.ThemeChangeReason.PlusLapsed)
							end
						end
					else
						module5(false).setColorThemeKey(themeKey)
						v6.setPersistedAccountTheme(v9, module4.Default)

						if module11 and not getHasRobloxSubscription(false) and v16 ~= themeKey then
							if not (v16 ~= module4.Default and v16 == v17) then
								return
							end

							v5.reportThemeChanged(false, themeKey, v5.ThemeChangeReason.PlusLapsed)
						end
					end
				end
			else
				local v16 = module5(false)
				local colorThemeKey = v16.getColorThemeKey(false)
				v16.setColorThemeKey(v13)
				selectDarkColorModeForSyncedTheme(colorThemeKey, v13)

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
				selectDarkColorModeForSyncedTheme(colorThemeKey, v13)
			end
		end, { v13, v9, canSeeExclusiveThemes })
	end

	local v14 = if module10 then v11(false) else useSignalState(getHasRobloxSubscription)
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

	local v15 = React.useCallback(function()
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
			v15()
		end
	end, { v15 })

	useRealtimeConnectionStateChanged("UserSettingsChanged", function(p2, p3)
		if p2 == Enum.ConnectionState.Connected and p3 then
			v15()
		end
	end, { v15 })

	local v16 = module14(appAppLifecycleObserverService)
	React.useEffect(function()
		if v16 == nil or v16.OnUnhide == nil then
			return
		end

		local onUnhideConnection = v16.OnUnhide:Connect(v15)

		return function()
			onUnhideConnection:Disconnect()
		end
	end, { v16, v15 })

	if module12 then
		local isRobloxPlusUpsellEligible = v10.isRobloxPlusUpsellEligible
		local v18 = if module10 then v11(false) else nil
		v8(v9, getHasRobloxSubscription, canSeeExclusiveThemes, isRobloxPlusUpsellEligible, v18)
	end
end

return useHydrateRobloxPlusThemeFromServerEffect
