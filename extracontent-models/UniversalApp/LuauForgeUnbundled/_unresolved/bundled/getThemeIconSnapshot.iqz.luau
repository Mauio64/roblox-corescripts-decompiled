local module = require("@luauforge/bundled/fQd")
local module2 = require("@luauforge/bundled/fKY")
local module3 = require("@luauforge/bundled/fRb")
local module4 = require("@luauforge/bundled/fQc")
local fFlagSeedAccountThemeFromDisk = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagSeedAccountThemeFromDisk

local function getHasPlusThemes(p2)
	if p2.canApplyPlusThemes == nil then
		return p2.hasRobloxPlusSubscription
	end

	return p2.canApplyPlusThemes
end

local function getAppliedThemeKey(data)
	local storedThemeKey = data.storedThemeKey

	if storedThemeKey == module2.Default then
		return storedThemeKey
	end

	local v5

	if data.canApplyPlusThemes == nil then
		v5 = data.hasRobloxPlusSubscription
	else
		v5 = data.canApplyPlusThemes
	end

	if
		module3.getThemeAccess(storedThemeKey, v5, data.isKids) == module3.ThemeAccess.Device
		or data.isRobloxPlusUpsellEligible and (fFlagSeedAccountThemeFromDisk or v5)
	then
		return storedThemeKey
	end

	return module2.Default
end

local function getThemeSource(p2, data)
	if p2 == module2.Default then
		return module4.ThemeSource.Default
	end

	if p2 ~= data.deviceThemeKey then
		return module4.ThemeSource.Account
	end

	local getThemeAccess = module3.getThemeAccess
	local v5

	if data.canApplyPlusThemes == nil then
		v5 = data.hasRobloxPlusSubscription
	else
		v5 = data.canApplyPlusThemes
	end

	if getThemeAccess(p2, v5, data.isKids) == module3.ThemeAccess.Device then
		return module4.ThemeSource.DeviceEvent
	end

	return module4.ThemeSource.Account
end

local function getIconSource(p2, p3)
	if p2 == module.AppIcon.Default then
		return module4.IconSource.Default
	end

	if p3 then
		return module4.IconSource.PlusPick
	end

	if module.canUseAppIcon(p2, false) then
		return module4.IconSource.OpenAccess
	end

	return module4.IconSource.PlusActivity
end

local function getThemeIconSnapshot(data)
	local appliedAppIcon = data.appliedAppIcon
	local v5 = data.storedThemeKey

	if v5 ~= module2.Default then
		local v6

		if data.canApplyPlusThemes == nil then
			v6 = data.hasRobloxPlusSubscription
		else
			v6 = data.canApplyPlusThemes
		end

		if
			module3.getThemeAccess(v5, v6, data.isKids) ~= module3.ThemeAccess.Device
			and not (data.isRobloxPlusUpsellEligible and (fFlagSeedAccountThemeFromDisk or v6))
		then
			v5 = module2.Default
		end
	end

	local v6

	if v5 == module2.Default then
		v6 = module4.ThemeSource.Default
	elseif v5 == data.deviceThemeKey then
		local getThemeAccess = module3.getThemeAccess
		local v7

		if data.canApplyPlusThemes == nil then
			v7 = data.hasRobloxPlusSubscription
		else
			v7 = data.canApplyPlusThemes
		end

		if getThemeAccess(v5, v7, data.isKids) == module3.ThemeAccess.Device then
			v6 = module4.ThemeSource.DeviceEvent
		else
			v6 = module4.ThemeSource.Account
		end
	else
		v6 = module4.ThemeSource.Account
	end

	local v7 = if data.canApplyPlusThemes == nil then data.hasRobloxPlusSubscription else data.canApplyPlusThemes
	local v8

	if appliedAppIcon then
		v8 = { appliedAppIcon = appliedAppIcon, iconSource = 0 }

		local hasRobloxPlusSubscription = data.hasRobloxPlusSubscription
		local v9

		if appliedAppIcon == module.AppIcon.Default then
			v9 = module4.IconSource.Default
		elseif hasRobloxPlusSubscription then
			v9 = module4.IconSource.PlusPick
		elseif module.canUseAppIcon(appliedAppIcon, false) then
			v9 = module4.IconSource.OpenAccess
		else
			v9 = module4.IconSource.PlusActivity
		end

		v8.iconSource = v9
	end

	return {
		appliedThemeKey = v5,
		themeSource = v6,
		isPlusSubscriber = v7,
		appIcon = v8
	}
end

return getThemeIconSnapshot
