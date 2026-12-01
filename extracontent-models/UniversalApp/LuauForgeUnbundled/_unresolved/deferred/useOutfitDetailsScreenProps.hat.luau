local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local RoactUtils = require("@game/CorePackages/Workspace/Packages/RoactUtils")
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch

local ReactFocusNavigation = require(CorePackages.Packages.ReactFocusNavigation)
local InputHandlers = require(CorePackages.Packages.InputHandlers)

local focusNavigationEventNameEnum = require("@luauforge/bundled/eqd").FocusNavigationEventNameEnum

local useIsSpatial = require("@game/CorePackages/Workspace/Packages/Responsive").useIsSpatial

local avatarScreen = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Enums.AvatarScreen

local useIsDirectional = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon").Hooks.useIsDirectional

local module2 = require("@luauforge/bundled/dXd")
local module3 = require("@luauforge/bundled/fMH")
local module4 = require("@luauforge/bundled/dYg")
local module5 = require("@luauforge/bundled/eeQ")
local module6 = require("@luauforge/bundled/gSD")

local fFlagAXOutfitDetailsSplitPaneWidth = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXOutfitDetailsSplitPaneWidth
local v5

if fFlagAXOutfitDetailsSplitPaneWidth then
	v5 = require("@luauforge/bundled/fLw")
else
	v5 = nil
end

require("@luauforge/deferred/hap")

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = focusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = focusNavigationEventNameEnum.NavigateBack
}

local function fn(p2)
	return p2.AvatarExperience.AvatarEditor.OutfitInfos
end

local function useOutfitDetailsScreenProps(data)
	local outfitId = data.outfitId
	local navigation = data.navigation
	local avatarRoute = data.avatarRoute
	local onClose = data.onClose

	local v6 = useDispatch()

	local v7 = useIsSpatial()
	local v8 = useSelector(module6)

	local v9 = useSelector(fn)
	local v10 = if v9 then v9[outfitId] or nil else nil

	React.useEffect(function()
		v6(module3(outfitId))
	end, { v6, outfitId })

	React.useEffect(function()
		v6(module4(true))

		return function()
			if
				avatarRoute.current.name ~= avatarScreen.OutfitDetails
				or avatarRoute.current.key == navigation.state.key
			then
				v6(module4(false))
			end
		end
	end, { v6, avatarRoute, navigation.state.key })

	local v11 = React.useCallback(function()
		if onClose then
			onClose()
		end

		module5.closeFocusedScreen(navigation)
	end, { navigation, onClose })

	local v12 = React.useMemo(function()
		return {
			[focusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlers.onRelease(function(p2)
					p2.cancelled = true
					v11()
				end)
			}
		}
	end, { v11 })
	local v13 = ReactFocusNavigation.useEventMap(navigateBacks)
	local v14 = ReactFocusNavigation.useEventHandlerMap(v12, v13)

	local v15 = useIsDirectional()

	if v10 then
		v10 = v10.isEditable == true and not v15
	end

	local udim, udim2

	if v8 then
		udim = UDim2.fromScale(0, 0)
		udim2 = UDim2.fromScale(1, 1)
	elseif v7 then
		udim = UDim2.fromScale(0, 0)
		udim2 = UDim2.fromScale(1, 1)
	else
		local newUDim2 = UDim2.new
		local v16

		if fFlagAXOutfitDetailsSplitPaneWidth then
			v16 = v5.getLandscapeNavWidth()
		else
			v16 = module2.LandscapeNavWidth
		end

		udim = newUDim2(v16, 0, 0, 0)

		local newUDim2_2 = UDim2.new
		local v17

		if fFlagAXOutfitDetailsSplitPaneWidth then
			v17 = v5.getLandscapeSceneWidth()
		else
			v17 = module2.LandscapeSceneWidth
		end

		udim2 = newUDim2_2(v17, 0, 1, 0)
	end

	return {
		outfitId = outfitId,
		isPortrait = v8,
		isSpatial = v7,
		showActionBar = v10 == true,
		onGoBack = v11,
		framePosition = udim,
		frameSize = udim2,
		panelRef = v14
	}
end

return useOutfitDetailsScreenProps
