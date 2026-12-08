local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local module = require("@luauforge/bundled/eAs")
local isVRAppBuild = require("@game/CorePackages/Workspace/Packages/AppCommonLib").IsVRAppBuild
local useDesignTokens = require("@game/CorePackages/Workspace/Packages/Style").useDesignTokens

local module2 = require("@luauforge/bundled/ixG")
local module3 = require("@luauforge/bundled/ixE")
local module4 = require("@luauforge/bundled/ixH")

local function AppThemeBackgroundLayer(props)
	local v5 = module2()
	local v6 = useDesignTokens()

	local v7 = if props.isVR == nil then isVRAppBuild() else props.isVR
	local v8

	if v5 == nil then
		v8 = false
	else
		v8 = not v7

		if v8 then
			v8 = not (props.currentPage == nil) and module3[props.currentPage] == true
		end
	end

	local v9 = module4()
	local v10 = v8 and not v9.isHidden
	local clipRight = v9.clipRight

	local createElement = React.createElement
	local fragment = React.Fragment
	local createElement2 = React.createElement
	local themeBackgroundLayer = module.ThemeBackgroundLayer

	if not v10 then
		v5 = nil
	end

	local v12 = {
		Layer = createElement2(
			themeBackgroundLayer,
			{
				image = v5,
				baseColor = v6.LuaApps.App.Page.BackgroundColor,
				overscan = 200,
				clipRight = clipRight
			},
			props.children
		),
		DeviceInsetBackground = 0
	}
	local v14 = if not v10 then props.deviceInsetBackground else nil
	v12.DeviceInsetBackground = v14
	return createElement(fragment, nil, v12)
end

return AppThemeBackgroundLayer
