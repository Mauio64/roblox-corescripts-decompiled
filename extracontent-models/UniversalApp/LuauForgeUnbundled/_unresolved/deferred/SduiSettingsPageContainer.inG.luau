local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local ReactFocusNavigation = require(CorePackages.Packages.ReactFocusNavigation)
local Foundation = require(CorePackages.Packages.Foundation)
local view = Foundation.View
local useFocusOnMount = require("@luauforge/bundled/eAm").useFocusOnMount
local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector

local module = require("@luauforge/bundled/fMK")
local sduiSettingsPage = require("@luauforge/deferred/inH").SduiSettingsPage
local useThemeBackground = require("@luauforge/bundled/eAs").useThemeBackground

local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagAppPageShellScrollToTopFocus = SharedFlags.FFlagAppPageShellScrollToTopFocus
local fFlagSduiSettingsFocusRef = SharedFlags.FFlagSduiSettingsFocusRef

local function SduiSettingsPageContainer()
	local v5 = useSelector(function(p2)
		return p2.TopBar.topBarHeight
	end)

	local v6 = useThemeBackground()
	local v7 = React.useMemo(function()
		if v6 then
			return { Color3 = v6.baseColor, Transparency = 1 }
		end

		return nil
	end, { v6 })
	local v8, v9

	if fFlagSduiSettingsFocusRef and fFlagAppPageShellScrollToTopFocus then
		local v10
		v10, v8 = ReactFocusNavigation.useMostRecentOrDefaultFocusBehavior()
		v9 = useFocusOnMount(v10)
	end

	local createElement = React.createElement

	if not fFlagSduiSettingsFocusRef then
		v8 = nil
	end

	local v11 = {
		ref = v8,
		tag = {
			["size-full"] = true,
			["bg-surface-0"] = v7 == nil
		},
		backgroundStyle = v7
	}

	local v12 = {
		TopBar = React.createElement(module.Container, {
			leftItem = module.BackButton,
			rightItems = { module.BuyRobuxButton, module.NotificationsButton }
		}),
		SettingsContent = 0
	}

	local createElement2 = React.createElement

	if not fFlagSduiSettingsFocusRef then
		v9 = nil
	end

	v12.SettingsContent = createElement2(sduiSettingsPage, {
		pageTopPadding = v5,
		defaultFocusRef = v9,
		backgroundStyle = v7
	})
	return createElement(view, v11, v12)
end

return SduiSettingsPageContainer
