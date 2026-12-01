local CorePackages = game:GetService("CorePackages")
local ReactUtils = require(CorePackages.Packages.ReactUtils)

local React = require(CorePackages.Packages.React)
local useNavigation = require("@game/CorePackages/Workspace/Packages/Navigation").useNavigation
local RoactGamepad = require(CorePackages.Packages.RoactGamepad)
local useInitializedValue = ReactUtils.useInitializedValue
require("@luauforge/bundled/dSj")

local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector
local AvatarExperienceNavigation = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation")
local avatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
local module2 = require("@luauforge/deferred/htR")
local module3 = require("@luauforge/deferred/htS")
local module4 = require("@luauforge/deferred/hub")
local module5 = require("@luauforge/deferred/htY")
local module6 = require("@luauforge/deferred/huc")
local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization
local module7 = require("@luauforge/bundled/fLu")
local module8 = require("@luauforge/deferred/hov")
local module9 = require("@luauforge/deferred/htL")

local module10 = require("@luauforge/deferred/hue")

local fFlagAXFilterAndSortViewExposureLogging = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXFilterAndSortViewExposureLogging

local fFlagAXPersonalizedRecommendationsMenu = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXPersonalizedRecommendationsMenu
local module11 = require("@luauforge/deferred/hjq")
local personalizedRecommendationsSettingsRow = module11.PersonalizedRecommendationsSettingsRow

local usePersonalizedRecommendationsFiltersSettings = module11.usePersonalizedRecommendationsFiltersSettings

local useDispatch = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useDispatch

local module12 = require("@luauforge/deferred/huf")
local module13 = require("@luauforge/bundled/eqw")
local module14 = require("@luauforge/bundled/fMl")
require("@luauforge/bundled/eeR")
local module15 = require("@luauforge/deferred/fMV")
local getUseSelectorDeepEquals = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon").Utils.getUseSelectorDeepEquals

local function getTotalSectionHeight(p2)
	return p2 + 24 + 24
end

local function getUntitledSectionHeight(p2)
	return p2 + 24
end

local function useSearchParameters()
	local v5 = useAvatarRoute()
	local detail = if v5.opaque.name == avatarScreen.CatalogSearch then v5.opaque.params.detail else nil

	return (useSelector(function(p2)
		if detail then
			return p2.SearchesParameters[detail]
		end

		return nil
	end, getUseSelectorDeepEquals()))
end

local function SortAndFiltersScreen(p2)
	local v5 = module5()
	local v6 = module6()
	local v7 = useNavigation()

	local v8 = RoactGamepad.useRefCache()

	local canApply = v5.canApply or v6.canApply
	local canReset = v5.canReset or v6.canReset

	local v9 = useDispatch()
	local v10 = module13(module14)

	local v11 = module8()

	local v12 = useSearchParameters()

	local function apply()
		v5.apply()
		v6.apply()
		v11:fire()
		v9(module12(v10))

		if v12 then
			v9(module15(v7, v12))
		end
	end

	local function reset()
		v5.reset()
		v6.reset()
	end

	local v13 = useLocalization({
		sorts = "Feature.Catalog.Label.Filter.Sorts",
		filters = "Feature.Catalog.Label.Filter.Filters"
	})
	local v14

	if fFlagAXPersonalizedRecommendationsMenu then
		v14 = usePersonalizedRecommendationsFiltersSettings()
	else
		v14 = nil
	end

	local surface = if v14 then v14.surface else nil

	local v15, v16 = React.useBinding(0)
	local mapped = v15:map(module7.mapHeightToSize)

	local v17, v18 = React.useBinding(0)
	local mapped2 = v17:map(module7.mapHeightToSize)

	local v19 = useInitializedValue(function()
		return React.joinBindings({ v15, v17 }):map(function(list)
			local item = list[1]
			local item2 = list[2]
			local v20 = item + 24 + 24 + (item2 + 24 + 24)

			return UDim2.new(1, 0, 0, v20)
		end)
	end)

	local heightBinding = if v14 then v14.heightBinding else nil
	local v20

	if fFlagAXPersonalizedRecommendationsMenu then
		v20 = React.useMemo(function()
			return React.joinBindings({ heightBinding, v15, v17 }):map(function(list)
				local item = list[1]
				local item2 = list[2]
				local item3 = list[3]
				local v21 = item + 24 + (item2 + 24 + 24) + (item3 + 24 + 24)

				return UDim2.new(1, 0, 0, v21)
			end)
		end, { heightBinding, v15, v17 })
	end

	local createElement = React.createElement
	local v22 = {
		canApply = canApply,
		canReset = canReset,
		onApply = apply,
		onReset = reset,
		closePeekViewSignal = v11,
		totalSize = nil,
		shouldCaptureFocus = false
	}

	if fFlagAXPersonalizedRecommendationsMenu and surface then
		v19 = v20
	end

	v22.totalSize = v19

	local v23 = if fFlagAXFilterAndSortViewExposureLogging then React.createElement(module10) else nil
	local v24

	if fFlagAXPersonalizedRecommendationsMenu and v14 and surface then
		v24 = React.createElement(module2, {
			LayoutOrder = 1,
			Size = v14.heightBinding:map(function(p3)
				return UDim2.new(1, 0, 0, p3 + 24)
			end),
			contentSize = v14.heightBinding:map(module7.mapHeightToSize)
		}, {
			RowFrame = React.createElement("Frame", {
				Size = UDim2.fromScale(1, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				[React.Change.AbsoluteSize] = function(p3)
					v14.updateHeight(p3.AbsoluteSize.Y)
				end
			}, {
				Row = React.createElement(personalizedRecommendationsSettingsRow, {
					surface = surface
				})
			})
		})
	end

	return createElement(module9, v22, {
		FilterAndSortViewExposureLogger = v23,
		SettingsSection = v24,
		FiltersSection = React.createElement(module2, {
			title = v13.filters,
			LayoutOrder = fFlagAXPersonalizedRecommendationsMenu and 2 or nil,
			Size = v15:map(function(p3)
				return UDim2.new(1, 0, 0, p3 + 24 + 24)
			end),
			contentSize = mapped
		}, {
			Filters = React.createElement(module3, {
				Size = mapped,
				filtersController = v5,
				frameRef = v8.Filters,
				NextSelectionDown = v8.Sorts,
				onHeightChanged = v16
			})
		}),
		SortsSection = React.createElement(module2, {
			title = v13.sorts,
			LayoutOrder = fFlagAXPersonalizedRecommendationsMenu and 3 or nil,
			Size = v17:map(function(p3)
				return UDim2.new(1, 0, 0, p3 + 24 + 24)
			end),
			contentSize = mapped2
		}, {
			Sorts = React.createElement(module4, {
				Size = mapped2,
				sortsController = v6,
				frameRef = v8.Sorts,
				NextSelectionUp = v8.Filters,
				onHeightChanged = v18
			})
		})
	})
end

return SortAndFiltersScreen
