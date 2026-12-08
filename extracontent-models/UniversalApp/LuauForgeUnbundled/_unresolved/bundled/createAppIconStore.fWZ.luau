local CorePackages = game:GetService("CorePackages")

local Signals = require(CorePackages.Packages.Signals)
local module = require("@luauforge/bundled/fVP")
local module2 = require("@luauforge/bundled/fXa")
local systemThemeService = require("@luauforge/bundled/fWg").GetSystemThemeService()

local module3 = require("@luauforge/bundled/fXb")
local module4 = require("@luauforge/bundled/fVR")

local v5 = if module4 then require("@luauforge/bundled/fVO") else nil

local function defaultNow()
	return DateTime.now().UnixTimestamp
end

local function defaultWindowSeconds()
	return module3
end

local function createAppIconStore(p2, p3, p4, p5)
	local v6 = p4 or defaultNow
	local v7 = p5 or defaultWindowSeconds
	local signal, v8 = Signals.createSignal(module2.getAppliedAppIcon(p3))
	local v9 = 0

	local function applyToDevice(p6): boolean
		if p6 == signal(false) then
			return false
		end

		if systemThemeService then
			systemThemeService:setAppIcon(module.NATIVE_NAME[p6])
		end

		v8(p6)
		module2.setAppliedAppIcon(p6, p3)
		return true
	end

	local function setAppIcon(p6)
		local v10

		if p6 == signal(false) then
			v10 = false
		else
			if systemThemeService then
				systemThemeService:setAppIcon(module.NATIVE_NAME[p6])
			end

			v8(p6)
			module2.setAppliedAppIcon(p6, p3)
			v10 = true
		end

		if v9 > 0 and signal(false) == p6 then
			module2.setPick(v9, p6, p3)
		end

		return v10
	end

	local function syncActiveUser(p6, p7, callback)
		v9 = p6
		local v10 = v6()
		local v11 = v10 - v7()
		local plusActivity = module2.getPlusActivity(p3)
		local flag = false
		local flag2 = false
		local flag3 = false

		if p6 > 0 then
			local v12 = tostring(p6)

			if p7 then
				plusActivity[v12] = v10
				flag = true
			elseif plusActivity[v12] ~= nil then
				plusActivity[v12] = nil
				flag = true
				flag2 = true
			end
		end

		local v12 = false

		for k, v13 in plusActivity do
			if v13 < v11 then
				plusActivity[k] = nil
				flag = true
				flag3 = true
			else
				v12 = true
			end
		end

		if flag then
			module2.setPlusActivity(plusActivity, p3)
		end

		if p6 > 0 and p7 then
			local v13 = module2.getPicks(p3)[tostring(p6)] or module.AppIcon.Default
			local v14

			if v13 == signal(false) then
				v14 = false
			else
				if systemThemeService then
					systemThemeService:setAppIcon(module.NATIVE_NAME[v13])
				end

				v8(v13)
				module2.setAppliedAppIcon(v13, p3)
				v14 = true
			end

			if module4 and v14 then
				return { appIcon = v13, reason = v5.AppIconChangeReason.AccountSwitch }
			end

			return nil
		else
			local v13 = signal(false)

			if not module.REQUIRES_PLUS[v13] or callback(v13) or v12 then
				return nil
			end

			local default = module.AppIcon.Default

			if default ~= signal(false) then
				if systemThemeService then
					systemThemeService:setAppIcon(module.NATIVE_NAME[default])
				end

				v8(default)
				module2.setAppliedAppIcon(default, p3)
			end

			if not module4 then
				return nil
			end

			local v14

			if flag2 then
				v14 = v5.AppIconChangeReason.PlusLapsed
			elseif flag3 then
				v14 = v5.AppIconChangeReason.PlusActivityExpired
			else
				v14 = v5.AppIconChangeReason.OpenAccessEnded
			end

			return { appIcon = module.AppIcon.Default, reason = v14 }
		end
	end

	return {
		getAppIcon = signal,
		setAppIcon = setAppIcon,
		syncActiveUser = syncActiveUser
	}
end

return createAppIconStore
