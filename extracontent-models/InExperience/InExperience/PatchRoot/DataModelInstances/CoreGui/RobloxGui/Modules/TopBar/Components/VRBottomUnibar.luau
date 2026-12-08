local CorePackages = game:GetService("CorePackages")

local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local VrSpatialUi = require(CorePackages.Workspace.Packages.VrSpatialUi)
local PanelType = VrSpatialUi.Constants.PanelType
local Panel3DInSpatialUI = VrSpatialUi.Panel3DInSpatialUI
local parent = script.Parent.Parent.Parent
local Unibar = require(parent.Chrome.ChromeShared.Unibar)
local MenuIcon = require(parent.TopBar.Components.Presentation.MenuIcon)
local MenuIcon2 = require(parent.TopBar.ComponentsV2.MenuIcon)
local RoactUtils = require(CorePackages.Workspace.Packages.RoactUtils)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector

local CoreGuiCommon = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local FFlagTopBarSignalizeKeepOutAreas = CoreGuiCommon.Flags.FFlagTopBarSignalizeKeepOutAreas

local InExperienceTopBar = require(CorePackages.Workspace.Packages.InExperienceTopBar)
local ExperienceAgeRatingBadge = require(CorePackages.Workspace.Packages.InExperienceTopBar.ExperienceAgeRatingBadge)
local FFlagExperienceAgeRatingBadge = InExperienceTopBar.Flags.FFlagExperienceAgeRatingBadge

local FFlagTopBarRefactor = InExperienceTopBar.Flags.FFlagTopBarRefactor

local function MenuIconWrapper(p)
	local v

	if FFlagTopBarSignalizeKeepOutAreas then
		v = CoreGuiCommon.Stores.GetKeepOutAreasStore(false)
	end

	local iconScale = useSelector(function(p2)
		if p2 and p2.displayOptions then
			return p2.displayOptions.menuOpen
		end

		return false
	end) and 1.5 or 1

	if FFlagTopBarRefactor then
		return (React.createElement(MenuIcon2, { showBadgeOver12 = p.showBadgeOver12 }))
	end

	local createElement = React.createElement
	local v2 = {
		layout = p.layout,
		iconScale = iconScale,
		showBadgeOver12 = p.showBadgeOver12,
		onAreaChanged = 0
	}
	local onAreaChanged

	if FFlagTopBarSignalizeKeepOutAreas then
		onAreaChanged = v.setKeepOutArea
	end

	v2.onAreaChanged = onAreaChanged
	return (createElement(MenuIcon, v2))
end

local function VRBottomUnibar(p)
	local v = FFlagExperienceAgeRatingBadge and p.showBadgeOver12 == true
	local v2 = nil
	local v3 = nil
	local v4

	if FFlagExperienceAgeRatingBadge then
		local v5
		v2, v5 = React.useBinding(true)
		v3 = v5
		v4 = React.useCallback(function(p2)
			v3(p2.GroupTransparency < 1)
		end, { v3 })
	else
		v4 = nil
	end

	if not Panel3DInSpatialUI then
		return nil
	end

	local createElement = React.createElement
	local v5 = {
		panelType = PanelType.BottomBar,
		keepVisibleWhenTopBarHidden = 0,
		controlsVisible = 0,
		renderFunction = 0,
		requireCanvasGroup = 0
	}
	local keepVisibleWhenTopBarHidden

	if FFlagExperienceAgeRatingBadge then
		keepVisibleWhenTopBarHidden = v
	end

	v5.keepVisibleWhenTopBarHidden = keepVisibleWhenTopBarHidden
	local controlsVisible

	if FFlagExperienceAgeRatingBadge then
		controlsVisible = v2
	end

	v5.controlsVisible = controlsVisible
	function v5.renderFunction(vector2: Vector2)
		local createElement2 = React.createElement
		local v6 = {}
		v6.Name = FFlagExperienceAgeRatingBadge and "AnimatablePanelManagedContent" or nil
		local visible

		if FFlagExperienceAgeRatingBadge then
			visible = v2
		end

		v6.Visible = visible
		v6[React.Change.GroupTransparency] = v4
		v6.BackgroundTransparency = 1
		v6.BorderSizePixel = 0
		local udim

		if FFlagExperienceAgeRatingBadge then
			udim = UDim2.fromOffset(0, vector2.Y)
		elseif FFlagTopBarRefactor then
			udim = UDim2.new(1, 0, 0, 0)
		else
			udim = UDim2.new(1, 0, 1, 0)
		end

		v6.Size = udim
		local automaticSize

		if FFlagExperienceAgeRatingBadge then
			automaticSize = Enum.AutomaticSize.X
		elseif FFlagTopBarRefactor then
			automaticSize = Enum.AutomaticSize.Y
		end

		v6.AutomaticSize = automaticSize

		local v7 = {
			ListLayout = React.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, 8)
			}),
			MenuIconFrame = 0,
			UnibarFrame = 0
		}
		local menuIconFrame

		if FFlagTopBarRefactor then
			menuIconFrame = React.createElement(Foundation.View, {
				Size = UDim2.new(0, 0, 1, 0),
				AutomaticSize = Enum.AutomaticSize.X,
				aspectRatio = {
					AspectRatio = 1,
					AspectType = Enum.AspectType.ScaleWithParentSize,
					DominantAxis = Enum.DominantAxis.Height
				}
			}, {
				MenuIcon = React.createElement(MenuIconWrapper, {
					layout = 1,
					showBadgeOver12 = p.showBadgeOver12 and not v
				})
			})
		else
			menuIconFrame = React.createElement(
				"Frame",
				{
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = UDim2.new(0, 0, 1, 0),
					AutomaticSize = Enum.AutomaticSize.X
				},
				{
					MenuIcon = React.createElement(MenuIconWrapper, {
						layout = 1,
						showBadgeOver12 = p.showBadgeOver12 and not v
					})
				}
			)
		end

		v7.MenuIconFrame = menuIconFrame

		v7.UnibarFrame = React.createElement(
			"Frame",
			{
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = UDim2.new(0, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.XY
			},
			{
				Unibar = React.createElement(Unibar, {
					layoutOrder = 1,
					onAreaChanged = function() end,
					onMinWidthChanged = function() end
				})
			}
		)
		local element = createElement2(FFlagExperienceAgeRatingBadge and "CanvasGroup" or "Frame", v6, v7)

		if not FFlagExperienceAgeRatingBadge then
			return element
		end

		local createElement3 = React.createElement
		local v8 = { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }
		local v9 = {
			Layout = React.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, 8)
			}),
			Controls = element,
			AgeRating = 0
		}
		local ageRating

		if v then
			ageRating = React.createElement(ExperienceAgeRatingBadge, {
				universeId = tostring(game.GameId),
				layoutOrder = 1
			})
		end

		v9.AgeRating = ageRating
		return createElement3("Frame", v8, v9)
	end

	v5.requireCanvasGroup = not FFlagExperienceAgeRatingBadge
	return createElement(Panel3DInSpatialUI, v5)
end

return React.memo(VRBottomUnibar)
