local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RobloxAppEnums").AppPage
require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/NavigationRodux")
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/Responsive")
local SocialLuaAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SocialLuaAnalytics")
local urlBuilder = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/UrlBuilder").UrlBuilder

local TextKeys = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Common/TextKeys")

local fFlagEnableGroupOverviewPane = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagEnableGroupOverviewPane
local fFlagEnableGroupSidebarSdui = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagEnableGroupSidebarSdui
local sources = SocialLuaAnalytics.Analytics.Enums.Sources

local function getEnterFrom(value)
	if not value then
		return sources.ProfilePlatform
	end

	if string.find(value, "^ExperienceDetailsPage") or string.find(value, "^GameDetails") then
		return "games"
	end

	if value == "ItemDetailsPage" then
		return "catalog"
	end

	return sources.ProfilePlatform
end

local function makeViewGroupPage(p2, onClose, value)
	local v5 = Responsive.GetInputModeStore(false).getPreferredInputType(false) == Responsive.Input.Directional

	if not fFlagEnableGroupOverviewPane or v5 then
		return {
			name = appPage.GenericWebPage,
			detail = urlBuilder.user.group({ groupId = p2 }),
			extraProps = { titleKey = TextKeys.Community, onClose = onClose }
		}
	end

	local v6 = { name = appPage.Groups, extraProps = 0 }
	local v7 = { groupId = p2, source = sources.ProfilePlatform, enterFrom = 0 }
	local v8

	if fFlagEnableGroupSidebarSdui then
		if value then
			if string.find(value, "^ExperienceDetailsPage") or string.find(value, "^GameDetails") then
				v8 = "games"
			else
				v8 = if value == "ItemDetailsPage" then "catalog" else sources.ProfilePlatform
			end
		else
			v8 = sources.ProfilePlatform
		end
	end

	v7.enterFrom = v8
	v6.extraProps = v7
	return v6
end

return makeViewGroupPage
