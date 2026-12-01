local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local Dash = require(CorePackages.Packages.Dash)
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle

local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector

local module = require("@luauforge/deferred/fPu")
local module2 = require("@luauforge/deferred/icb")
local module3 = require("@luauforge/bundled/fFJ")
local module4 = require("@luauforge/deferred/icd")
local useAppPolicy = require("@game/CorePackages/Workspace/Packages/UniversalAppPolicy").useAppPolicy
local Responsive = require("@game/CorePackages/Workspace/Packages/Responsive")
local useBreakpointXOrLarger = Responsive.useBreakpointXOrLarger
local ReactFocusNavigation = require(CorePackages.Packages.ReactFocusNavigation)

local useProperty = require("@luauforge/bundled/fHY").useProperty

local fFlagLuaAppResponsiveEnginePreferredInput = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppResponsiveEnginePreferredInput
local module6 = require("@luauforge/deferred/icF")

local fFlagEnableMorePageExitButtonSupport = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableMorePageExitButtonSupport

local fFlagEnableMorePageDirectionalLayoutRolloutFix = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableMorePageDirectionalLayoutRolloutFix
local defineFastFlag = game:DefineFastFlag("MorePageExitButtonNotAllowed", false)

local useNavBarPlacement = if module6 then require("@luauforge/bundled/dRO").useNavBarPlacement else nil

return function()
	local backgroundDefault = useStyle().Theme.BackgroundDefault
	local v5 = useBreakpointXOrLarger(Responsive.Keys.Medium)
	local v6 = useSelector(function(p2)
		return p2.TopBar.topBarHeight
	end)

	local v7 = module2()
	local v8 = React.useMemo(function()
		return Dash.reduce(v7, function(list, p2)
			if p2.type == module.SectionType.Navigation then
				return { Dash.append(list[1], p2.contents), list[2] }
			end

			if p2.type == module.SectionType.Action then
				return { list[1], Dash.append(list[2], p2.contents) }
			end

			return list
		end, { {}, {} })
	end, { v7 })

	local v9 = false
	local v10

	if fFlagEnableMorePageDirectionalLayoutRolloutFix then
		v10 = useAppPolicy(function(p2)
			return p2.getMoreGridDirectionalLayoutPreferred()
		end)
	else
		local v11 = useProperty(UserInputService, "TouchEnabled")
		local v12 = useProperty(UserInputService, "KeyboardEnabled")
		local v13 = useProperty(UserInputService, "MouseEnabled")

		if fFlagLuaAppResponsiveEnginePreferredInput then
			v10 = Responsive.usePreferredInput() == Responsive.Input.Directional and not (v11 or v12 or v13)
		else
			v10 = Responsive.usePreferredInput() == Responsive.Input.Directional
		end
	end

	if fFlagEnableMorePageExitButtonSupport then
		v9 = useAppPolicy(function(p2)
			return p2.getMorePageExitButtonEnabled()
		end) and not defineFastFlag
	end

	local v11 = if module6 then useNavBarPlacement() else nil

	local v12, v13 = ReactFocusNavigation.useMostRecentOrDefaultFocusBehavior()

	local createElement = React.createElement
	local v15 = {
		ref = v13,
		Size = UDim2.new(1, 0, 1, 0),
		BorderSizePixel = 0,
		BackgroundColor3 = backgroundDefault.Color,
		BackgroundTransparency = backgroundDefault.Transparency
	}

	local v17 = if not v10 then React.createElement(module3.Container, {
		leftItem = module3.BackButton,
		rightItems = { module3.BuyRobuxButton, module3.NotificationsButton }
	}) else nil
	return createElement("Frame", v15, {
		TopBarMorePage = v17,
		MorePageContent = React.createElement(module4, {
			defaultFocusRef = v12,
			isWideView = v5,
			isDirectional = v10,
			isExitButtonSupported = v9,
			itemTable = v8,
			topBarHeight = v10 and 0 or v6,
			navBarPlacement = v11
		})
	})
end
