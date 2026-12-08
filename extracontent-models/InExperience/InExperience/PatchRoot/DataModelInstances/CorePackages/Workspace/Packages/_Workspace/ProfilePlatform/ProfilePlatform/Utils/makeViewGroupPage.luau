local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local parent = ProfilePlatform.Parent

local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
require(parent.NavigationRodux)
local Responsive = require(parent.Responsive)
local SocialLuaAnalytics = require(parent.SocialLuaAnalytics)
local UrlBuilder = require(parent.UrlBuilder)
local urlBuilder = UrlBuilder.UrlBuilder

local TextKeys = require(ProfilePlatform.Common.TextKeys)

local SharedFlags = require(parent.SharedFlags)
local FFlagEnableGroupOverviewPane = SharedFlags.FFlagEnableGroupOverviewPane
local SharedFlags2 = require(parent.SharedFlags)
local FFlagEnableGroupSidebarSdui = SharedFlags2.FFlagEnableGroupSidebarSdui
local Sources = SocialLuaAnalytics.Analytics.Enums.Sources

local function getEnterFrom(value: string?) -- 1 equivalent call inferred from this helper
	if not value then
		return Sources.ProfilePlatform
	end

	if string.find(value, "^ExperienceDetailsPage") or string.find(value, "^GameDetails") then
		return "games"
	end

	if value == "ItemDetailsPage" then
		return "catalog"
	end

	return Sources.ProfilePlatform
end

local function makeViewGroupPage(groupId: string, onClose, value: string?)
	local v = Responsive.GetInputModeStore(false).getPreferredInputType(false) == Responsive.Input.Directional

	if not FFlagEnableGroupOverviewPane or v then
		return {
			name = AppPage.GenericWebPage,
			detail = urlBuilder.user.group({ groupId = groupId }),
			extraProps = { titleKey = TextKeys.Community, onClose = onClose }
		}
	end

	local v2 = { name = AppPage.Groups, extraProps = 0 }
	local extraProps = { groupId = groupId, source = Sources.ProfilePlatform, enterFrom = 0 }
	local enterFrom

	if FFlagEnableGroupSidebarSdui then
		enterFrom = getEnterFrom(value) -- inferred equivalent call
	end

	extraProps.enterFrom = enterFrom
	v2.extraProps = extraProps
	return v2
end

return makeViewGroupPage
