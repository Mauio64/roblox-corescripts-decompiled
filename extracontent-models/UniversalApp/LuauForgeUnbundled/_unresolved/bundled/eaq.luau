local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
require(CorePackages.Packages.UIBlox)

local module = require("@luauforge/bundled/ean")
local module2 = require("@luauforge/bundled/ear")
local module3 = require("@luauforge/bundled/eax")

local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagBuildExperienceUnreadService = SharedFlags.FFlagBuildExperienceUnreadService
local fFlagBuildNewUserWithDotOnBuildTab = SharedFlags.FFlagBuildNewUserWithDotOnBuildTab

local function BuildTabBadgeIcon(props)
	local v5

	if fFlagBuildNewUserWithDotOnBuildTab then
		v5 = fFlagBuildExperienceUnreadService and module2().showBadge
	else
		v5 = module2().showBadge
	end

	local v6 = if fFlagBuildNewUserWithDotOnBuildTab then module3(props.isChecked) else nil

	local createElement = React.createElement
	local v8 = {
		icon = props.renderIcon(props.isChecked, props.controlState),
		showBadge = 0,
		testId = "AppNav.BuildTabBadgeIcon.Dot"
	}

	if fFlagBuildNewUserWithDotOnBuildTab then
		v5 = v5 or v6
	end

	v8.showBadge = v5
	return createElement(module, v8)
end

return React.memo(BuildTabBadgeIcon)
