local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local module = require("@luauforge/bundled/ekv")
local fFlagAppIconSelectionPage = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAppIconSelectionPage

local module2 = require("@luauforge/bundled/fQE")
local module3 = require("@luauforge/bundled/fWG")
local module4 = require("@luauforge/bundled/fWY")
local module5 = require("@luauforge/bundled/iyp")
local module6 = require("@luauforge/bundled/fVO")
local module7 = require("@luauforge/bundled/iyq")

local v5 = if module7 then require("@luauforge/bundled/iyr") else nil

local appAppLifecycleObserverService = if module7 then require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppAppLifecycleObserverService else nil

local module8 = require("@luauforge/bundled/fOP")

local v6 = if module7 then require("@luauforge/bundled/eAF") else nil

local set = {}

local v7 = {}

local function useReportThemeIconSnapshot(p2, p3, p4, isRobloxPlusUpsellEligible, canApplyPlusThemes)
	local v8 = useSignalState(p3) == true
	local v9 = if canApplyPlusThemes == nil then v8 else canApplyPlusThemes
	local v10

	if fFlagAppIconSelectionPage then
		v10 = module8(function(p5)
			return p5.getShowAppIconSetting()
		end) == true
	else
		v10 = false
	end

	local userSettingsStore = module.UserSettings.getUserSettingsStore(false)
	local v12 = useSignalState((React.useMemo(function()
		return Signals.createComputed(function(p5)
			return userSettingsStore.getAccountThemeStatus(p5)
		end)
	end, { userSettingsStore })))
	local v13 = p2 > 0 and (not (v9 and p4) or v12 ~= "NotReady")
	local v14 = React.useCallback(function()
		if not v13 then
			return
		end

		local v15 = if module7 then DateTime.now().UnixTimestamp // 86400 else nil

		if module7 then
			if v7[p2] == v15 then
				return
			end

			v7[p2] = v15

			if v5.wasSentOnDay(p2, v15) then
				return
			end
		elseif set[p2] then
			return
		else
			set[p2] = true
		end

		local reportThemeIconSnapshot = module6.reportThemeIconSnapshot
		local v17 = {
			storedThemeKey = module2(false).getColorThemeKey(false),
			deviceThemeKey = module3.getThemeKey(),
			appliedAppIcon = 0,
			hasRobloxPlusSubscription = 0,
			canApplyPlusThemes = 0,
			isRobloxPlusUpsellEligible = 0,
			isKids = 0
		}
		local v18 = if v10 then module4(false).getAppIcon(false) else nil
		v17.appliedAppIcon = v18
		v17.hasRobloxPlusSubscription = v8
		v17.canApplyPlusThemes = canApplyPlusThemes
		v17.isRobloxPlusUpsellEligible = isRobloxPlusUpsellEligible
		v17.isKids = not p4
		reportThemeIconSnapshot(module5(v17))

		if module7 then
			v5.markSentOnDay(p2, v15)
		end
	end, { p2, v13, v8, p4, isRobloxPlusUpsellEligible, v10, canApplyPlusThemes })

	React.useEffect(function()
		if not v13 then
			return nil
		end

		local thread = task.defer(v14)
		return function()
			task.cancel(thread)
		end
	end, { v13, v14 })

	if module7 then
		local v15 = v6(appAppLifecycleObserverService)

		React.useEffect(function()
			if v15 == nil or v15.OnUnhide == nil then
				return nil
			end

			local onUnhideConnection = v15.OnUnhide:Connect(v14)
			return function()
				onUnhideConnection:Disconnect()
			end
		end, { v15, v14 })
	end
end

return useReportThemeIconSnapshot
