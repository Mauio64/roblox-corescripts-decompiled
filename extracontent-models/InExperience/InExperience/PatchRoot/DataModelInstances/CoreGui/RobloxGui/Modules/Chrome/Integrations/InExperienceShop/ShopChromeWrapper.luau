local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")

local React = require(CorePackages.Packages.React)
local ReactUtils = require(CorePackages.Packages.ReactUtils)
local Signals = require(CorePackages.Packages.Signals)
local useEventConnection = ReactUtils.useEventConnection
local Service = require(Chrome.Service)
local ViewportUtil = require(Chrome.ChromeShared.Service.ViewportUtil)
local closeWindowBesideSideSheet = require(Chrome.Integrations.closeWindowBesideSideSheet)
require(Chrome.ChromeShared.Service.WindowSizeSignal)
local Constants = require(Chrome.ChromeShared.Unibar.Constants)

local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu

local InExperienceShop = require(CorePackages.Workspace.Packages.InExperienceShop)
local ShopContainer = InExperienceShop.ShopContainer

local function ShopChromeWrapper(props)
	local windowSize = props.windowSize
	local state, setState = React.useState(false)

	local v = React.useCallback(function(vector2: Vector2)
		local y = GuiService.TopbarInset.Max.Y

		local v = FFlagKeepSideSheetOpenBesideMenu and InExperienceSideSheet.getBesideSideSheetWindowArea()

		if v then
			windowSize:requestSize(v.size.X, v.size.Y, true)
			setState(false)
		else
			local v2 = vector2.X < props.maxWindowWidth or vector2.Y - y < props.maxWindowHeight

			if v2 then
				windowSize:requestSize(vector2.X, vector2.Y - y)
			else
				windowSize:requestSize(
					math.min(props.maxWindowWidth, vector2.X),
					(math.min(props.maxWindowHeight, vector2.Y - y))
				)
			end

			setState(v2)
		end
	end, { windowSize, props.maxWindowWidth, props.maxWindowHeight })

	useEventConnection(GuiService:GetPropertyChangedSignal("TopbarInset"), function()
		v(ViewportUtil.screenSize:get())
	end)

	React.useEffect(function()
		local screenSizeConnection = ViewportUtil.screenSize:connect(v)
		local v2 = nil

		if FFlagKeepSideSheetOpenBesideMenu then
			v2 = Signals.createEffect(function(p)
				InExperienceSideSheet.getBesideSideSheetWindowArea(p)
				v(ViewportUtil.screenSize:get())
			end)
		else
			v(ViewportUtil.screenSize:get())
		end

		return function()
			screenSizeConnection:disconnect()

			if FFlagKeepSideSheetOpenBesideMenu and v2 then
				v2()
			end
		end
	end, { v })

	local toggleWindow = React.useCallback(function()
		if FFlagKeepSideSheetOpenBesideMenu then
			closeWindowBesideSideSheet(Constants.IN_EXPERIENCE_SHOP_ID)
		else
			Service:toggleWindow(Constants.IN_EXPERIENCE_SHOP_ID)
		end
	end, {})

	return React.createElement(ShopContainer, { fullScreen = state, toggleWindow = toggleWindow })
end

return ShopChromeWrapper
