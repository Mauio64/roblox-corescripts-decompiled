local CorePackages = game:GetService("CorePackages")

local Cryo = require(CorePackages.Packages.Cryo)
local module = require("@luauforge/bundled/dPm")
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local images = UIBlox.App.ImageSet.Images
local useStyle = UIBlox.Core.Style.useStyle
local isVRAppBuild = require("@game/CorePackages/Workspace/Packages/AppCommonLib").IsVRAppBuild
local isTenFootInterface = require("@game/CorePackages/Workspace/Packages/AppCommonLib").isTenFootInterface
local NavigationRodux = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxAppToastsRodux/NavigationRodux")
local module3 = require("@luauforge/bundled/dZW")

local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagAppNavMyStatsTab = SharedFlags.FFlagAppNavMyStatsTab
local fFlagEnableBuildTabOverride = SharedFlags.FFlagEnableBuildTabOverride
local fFlagBuildTabUsesCanViewBuild = SharedFlags.FFlagBuildTabUsesCanViewBuild
local fFlagReplaceNavbarIconsWithFoundation = SharedFlags.FFlagReplaceNavbarIconsWithFoundation
local module5 = require("@luauforge/bundled/dZX")
local module6 = require("@luauforge/bundled/ead")

local Foundation = require(CorePackages.Packages.Foundation)
local icon = Foundation.Icon
local iconName = Foundation.Enums.IconName
local iconVariant = Foundation.Enums.IconVariant
local iconSize = Foundation.Enums.IconSize
local view = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local fFlagAppIaHomeSubTab = SharedFlags.FFlagAppIaHomeSubTab
local fFlagEnableArgus = SharedFlags.FFlagEnableArgus
local fFlagArgoEnableMoments = SharedFlags.FFlagArgoEnableMoments
local fFlagFlyoutRemoveMomentsForArgoEnabled = SharedFlags.FFlagFlyoutRemoveMomentsForArgoEnabled
local fFlagAppNavBarPerItemThemeOverride = SharedFlags.FFlagAppNavBarPerItemThemeOverride
local fFlagEnableSubTabForSpatial = SharedFlags.FFlagEnableSubTabForSpatial
local fFlagEnableSubTabOverride = SharedFlags.FFlagEnableSubTabOverride
local fFlagEnableChartsInFlyout = SharedFlags.FFlagEnableChartsInFlyout
local fFlagEnableIsChartsInSubTab = SharedFlags.FFlagEnableIsChartsInSubTab

local module7 = require("@luauforge/bundled/eae")
local module8 = require("@luauforge/bundled/eai")
local fFlagSubTabUseHomeContainerOnConsole = SharedFlags.FFlagSubTabUseHomeContainerOnConsole
local module9 = require("@luauforge/bundled/eak")
local flyoutSidePanelIXP = require("@luauforge/bundled/eaj").FlyoutSidePanelIXP
local fFlagEnableAndroidTvAppPolicies = SharedFlags.FFlagEnableAndroidTvAppPolicies
local getFFlagEnableVRChartsTab = SharedFlags.GetFFlagEnableVRChartsTab
local fFlagRenameAvatarToMe = SharedFlags.FFlagRenameAvatarToMe
local fFlagAppChatOnConsoles = SharedFlags.FFlagAppChatOnConsoles
local module10 = require("@luauforge/bundled/eal")

local v5 = if module10 then require("@luauforge/bundled/eam") else nil

local fFlagBuildExperienceUnreadService = SharedFlags.FFlagBuildExperienceUnreadService
local fFlagBuildNewUserWithDotOnBuildTab = SharedFlags.FFlagBuildNewUserWithDotOnBuildTab
local v6

if fFlagBuildExperienceUnreadService or fFlagBuildNewUserWithDotOnBuildTab then
	v6 = require("@luauforge/bundled/eaq")
else
	v6 = nil
end

local module11 = require("@luauforge/bundled/eaL")

local UniversalAppPolicy = require("@game/CorePackages/Workspace/Packages/UniversalAppPolicy")

local v7 = false

local function fn(p2)
	local function fn2(p3)
		local tokens = useStyle().Tokens
		local v8 = if p3.isChecked then tokens.Color.Content.Emphasis else tokens.Color.Content.Default
		return React.createElement(module11, {
			Size = tokens.Size.Size_700,
			ZIndex = 0,
			BackgroundColor3 = v8.Color3,
			BackgroundTransparency = v8.Transparency
		})
	end

	local v8 = {
		page = module.Home,
		iconImage = 0,
		iconCheckedImage = 0,
		labelText = "CommonUI.Features.Label.Home",
		actionType = 0,
		badgeCount = nil
	}

	local v9 = if fFlagReplaceNavbarIconsWithFoundation then { name = iconName.House } else images["icons/menu/home_off"]
	v8.iconImage = v9

	local v10 = if fFlagReplaceNavbarIconsWithFoundation then {
		name = iconName.House,
		variant = iconVariant.Filled
	} else images["icons/menu/home_on"]
	v8.iconCheckedImage = v10

	v8.actionType = Enum.AppShellActionType.TapHomePageTab

	local v11 = {
		page = module.Games,
		iconImage = 0,
		iconCheckedImage = 0,
		labelText = "CommonUI.Features.Label.Charts",
		actionType = 0,
		badgeCount = nil
	}

	local v12 = if fFlagReplaceNavbarIconsWithFoundation then {
		name = iconName.ChartThreeVerticalBars
	} else images["icons/menu/charts_off"]
	v11.iconImage = v12

	local v13 = if fFlagReplaceNavbarIconsWithFoundation then {
		name = iconName.ChartThreeVerticalBars,
		variant = iconVariant.Filled
	} else images["icons/menu/charts_on"]
	v11.iconCheckedImage = v13

	v11.actionType = Enum.AppShellActionType.TapGamePageTab

	local v14 = {
		page = module.Moments,
		iconImage = 0,
		iconCheckedImage = 0,
		labelText = "CommonUI.Features.Label.Moments",
		actionType = nil,
		badgeCount = nil,
		preferredTheme = 0
	}

	local v15 = if fFlagReplaceNavbarIconsWithFoundation then {
		name = iconName.Moments
	} else images["icons/brands/moments"]
	v14.iconImage = v15

	local v16 = if fFlagReplaceNavbarIconsWithFoundation then {
		name = iconName.Moments,
		variant = iconVariant.Filled
	} else images["icons/brands/moments-fill"]
	v14.iconCheckedImage = v16

	v14.preferredTheme = fFlagAppNavBarPerItemThemeOverride and "Dark" or nil
	local v17

	if fFlagAppIaHomeSubTab then
		v17 = {
			page = NavigationRodux.Constants.HomeContainerName,
			subTabPages = module3.Constants.HOME_CONTAINER_SUB_TAB_PAGES,
			iconImage = 0,
			iconCheckedImage = 0,
			labelText = "CommonUI.Features.Label.Home",
			actionType = 0,
			badgeCount = nil
		}

		local v18 = if fFlagReplaceNavbarIconsWithFoundation then {
			name = iconName.House
		} else images["icons/menu/home_off"]
		v17.iconImage = v18

		local v19 = if fFlagReplaceNavbarIconsWithFoundation then {
			name = iconName.House,
			variant = iconVariant.Filled
		} else images["icons/menu/home_on"]
		v17.iconCheckedImage = v19

		v17.actionType = Enum.AppShellActionType.TapHomePageTab
	end

	local function fn3(p3, p4)
		return React.createElement(fn2, { isChecked = p3 })
	end

	local v18 = {
		page = module.AvatarExperienceRoot,
		renderIcon = module10 and function(p3, p4)
			return React.createElement(v5, {
				renderIcon = fn3,
				isChecked = p3,
				controlState = p4
			})
		end or fn3,
		labelText = fFlagRenameAvatarToMe and "CommonUI.Features.Label.Me" or "CommonUI.Features.Label.Avatar",
		actionType = Enum.AppShellActionType.TapAvatarTab,
		badgeCount = nil
	}

	local v19 = module7()
	local v20 = {
		page = module.Chat,
		iconImage = fFlagReplaceNavbarIconsWithFoundation and { name = v19.icon } or nil,
		iconCheckedImage = fFlagReplaceNavbarIconsWithFoundation and {
			name = v19.icon,
			variant = iconVariant.Filled
		} or nil,
		labelText = v19.label,
		actionType = Enum.AppShellActionType.TapChatTab,
		badgeCount = nil,
		renderIcon = not fFlagReplaceNavbarIconsWithFoundation and function(p3)
			local createElement = React.createElement

			local createElement2 = React.createElement
			local v25 = { name = v19.icon, size = iconSize.Large, variant = 0 }
			local v26 = if p3 then iconVariant.Filled else iconVariant.Regular
			v25.variant = v26
			return createElement(view, { tag = "auto-xy padding-xxsmall" }, {
				Icon = createElement2(icon, v25)
			})
		end or nil
	}

	local v21 = {
		page = module.More,
		iconImage = 0,
		iconCheckedImage = 0,
		labelText = "CommonUI.Features.Label.More",
		actionType = nil,
		badgeCount = nil
	}

	local v22 = if fFlagReplaceNavbarIconsWithFoundation then {
		name = iconName.CircleThreeDotsHorizontal
	} else images["icons/menu/more_off"]
	v21.iconImage = v22

	local v23 = if fFlagReplaceNavbarIconsWithFoundation then {
		name = iconName.CircleThreeDotsHorizontal,
		variant = iconVariant.Filled
	} else images["icons/menu/more_on"]
	v21.iconCheckedImage = v23
	local v24

	if fFlagBuildTabUsesCanViewBuild then
		v24 = module6(UniversalAppPolicy.getAppFeaturePolicies())
	else
		v24 = fFlagEnableBuildTabOverride

		if fFlagAppNavMyStatsTab and not fFlagEnableBuildTabOverride then
			v24 = UniversalAppPolicy.getAppFeaturePolicies().getCanViewBuild()
		end
	end

	local v25

	if v24 then
		local function fn4(p3)
			local v26 = useTokens()
			React.useEffect(function()
				if not v7 then
					v7 = true
					module5("TAB_IMPRESSION", {})
				end
			end, {})

			local createElement = React.createElement

			local createElement2 = React.createElement
			local v31 = {
				name = iconName.Nebula,
				size = iconSize.Large,
				variant = 0,
				style = 0
			}
			local v32 = if p3.isChecked then iconVariant.Filled else iconVariant.Regular
			v31.variant = v32
			local v33 = if p3.isChecked then v26.Color.Content.Emphasis else v26.Color.Content.Default
			v31.style = v33
			return createElement(view, { tag = "auto-xy padding-xxsmall" }, {
				Icon = createElement2(icon, v31)
			})
		end

		v25 = {
			page = module.Build,
			renderIcon = function(p3, p4)
				return React.createElement(fn4, { isChecked = p3 })
			end,
			labelText = "CommonUI.Features.NavBar.Build",
			actionType = nil,
			badgeCount = nil
		}

		if fFlagBuildExperienceUnreadService or fFlagBuildNewUserWithDotOnBuildTab then
			local renderIcon = v25.renderIcon
			function v25.renderIcon(p3, p4)
				return React.createElement(v6, {
					renderIcon = renderIcon,
					isChecked = p3,
					controlState = p4
				})
			end
		end
	end

	local v26 = {
		page = module.ViewFriends,
		labelText = "Feature.SocialTab.Label.Connect",
		iconImage = 0,
		iconCheckedImage = 0,
		actionType = 0,
		badgeCount = nil
	}

	local v27 = if fFlagReplaceNavbarIconsWithFoundation then {
		name = iconName.TwoPeople
	} else images["icons/menu/friends"]
	v26.iconImage = v27

	local v28 = if fFlagReplaceNavbarIconsWithFoundation then {
		name = iconName.TwoPeople,
		variant = iconVariant.Filled
	} else images["icons/menu/friendsOn"]
	v26.iconCheckedImage = v28

	v26.actionType = Enum.AppShellActionType.TapChatTab

	local vrAppBuild = isVRAppBuild()
	local tenFootInterface = isTenFootInterface()

	local v29 = false

	if p2 == nil then
		if fFlagEnableArgus and require("@luauforge/bundled/epb")(false).getHasMomentsAccess(false) then
			v29 = fFlagArgoEnableMoments
		end
	else
		v29 = p2
	end

	local v30

	if vrAppBuild then
		v18.isSecondary = true

		if
			(fFlagEnableSubTabForSpatial or fFlagEnableSubTabOverride)
			and fFlagAppIaHomeSubTab
			and flyoutSidePanelIXP.isHomeSubTabEnabled()
		then
			v30 = { v17, v20, v21, v18 }

			if
				fFlagEnableIsChartsInSubTab
				and not flyoutSidePanelIXP.isChartsInSubTab()
				and getFFlagEnableVRChartsTab()
			then
				table.insert(v30, 2, v11)
			end
		else
			v30 = getFFlagEnableVRChartsTab() and { v8, v11, v20, v21, v18 } or {
				v8,
				v20,
				v21,
				v18
			}
		end
	elseif tenFootInterface then
		if fFlagSubTabUseHomeContainerOnConsole and fFlagAppIaHomeSubTab then
			if not flyoutSidePanelIXP.isHomeSubTabEnabled() then
				v17 = v8
			end
		else
			v17 = v8
		end

		v30 = { nil, nil, nil, nil }

		if fFlagAppChatOnConsoles then
			v26 = v20
		end

		v30[1], v30[2], v30[3], v30[4] = v17, v18, v26, v21
	elseif fFlagAppIaHomeSubTab and flyoutSidePanelIXP.isHomeSubTabEnabled() then
		v30 = module9 and { v17, v20, v18, v21 } or { v17, v18, v20, v21 }

		if v24 and not tenFootInterface then
			table.insert(v30, module9 and 2 or 3, v25)
		end

		if fFlagEnableIsChartsInSubTab and not flyoutSidePanelIXP.isChartsInSubTab() then
			table.insert(v30, 2, v11)
		end
	else
		v30 = module9 and { v8, v11, v20, v18, v21 } or { v8, v11, v18, v20, v21 }

		if v24 and not tenFootInterface then
			table.insert(v30, module9 and 3 or 4, v25)
		end
	end

	if not v29 then
		return v30
	end

	local v31 = if fFlagFlyoutRemoveMomentsForArgoEnabled then require("@luauforge/bundled/epl") else nil
	local v32

	if fFlagFlyoutRemoveMomentsForArgoEnabled then
		v32 = v31()
	else
		v32 = not (vrAppBuild or tenFootInterface)
	end

	if v32 then
		table.insert(v30, 2, v14)
	end

	return v30
end

function LUAUWEAVE_MODULE_GLOBALS_dZV_getBottomBarItems(p2)
	return fn(p2)
end

return function(p2)
	local result = {}
	local filtered = LUAUWEAVE_MODULE_GLOBALS_dZV_getBottomBarItems(p2)

	if not isTenFootInterface() or fFlagAppChatOnConsoles then
		local getCanSeeChatTab = UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTab

		if getCanSeeChatTab and not getCanSeeChatTab() then
			filtered = Cryo.List.filter(filtered, function(p3): boolean
				return p3.page ~= module.Chat
			end)
		end
	end

	if module8 then
		filtered = Cryo.List.filter(filtered, function(p3): boolean
			return p3.page ~= module.More
		end)
	end

	if fFlagEnableChartsInFlyout and flyoutSidePanelIXP.isChartsInFlyoutEnabled() then
		filtered = Cryo.List.filter(filtered, function(p3): boolean
			return p3.page ~= module.Games
		end)
	end

	if fFlagEnableAndroidTvAppPolicies then
		local getHidesGamesTab = UniversalAppPolicy.getAppFeaturePolicies().getHidesGamesTab

		if getHidesGamesTab and getHidesGamesTab() then
			filtered = Cryo.List.filter(filtered, function(p3): boolean
				return p3.page ~= module.Games
			end)
		end
	end

	for i, v8 in ipairs(filtered) do
		if fFlagAppIaHomeSubTab and v8.subTabPages then
			for j, subTabPage in ipairs(v8.subTabPages) do
				result[subTabPage] = i
			end
		else
			result[v8.page] = i
		end
	end

	return filtered, result
end
