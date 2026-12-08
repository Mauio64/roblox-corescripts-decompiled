local React = require("@game/CorePackages/Workspace/Packages/React")

local module2 = require("@luauforge/bundled/dPz")
local useStackScreens = module2.useStackScreens
local viewState = module2.ViewState

local module3 = require("@luauforge/bundled/dPJ")
local module4 = require("@luauforge/bundled/dQg")
local useSignalState = require("@luauforge/bundled/dQh").useSignalState
local module5 = require("@luauforge/bundled/dPw")
local fFlagEnableSplitPane = module5.FFlagEnableSplitPane
local fFlagEnableSplitPaneStackFallbackFix = module5.FFlagEnableSplitPaneStackFallbackFix
local fFlagSplitPaneIneligibleStackFallback = module5.FFlagSplitPaneIneligibleStackFallback
local fFlagSplitPaneOpaqueExpandedPages = module5.FFlagSplitPaneOpaqueExpandedPages
local fFlagSplitPaneEnableStackVisibilityRules = module5.FFlagSplitPaneEnableStackVisibilityRules

local v5 = if fFlagEnableSplitPane then require("@luauforge/bundled/dQf") else nil
local supportPaneMode

if fFlagSplitPaneOpaqueExpandedPages then
	supportPaneMode = require("@luauforge/bundled/dQi").Enums.SupportPaneMode
else
	supportPaneMode = nil
end

local isSupportPaneScreen = if fFlagEnableSplitPane then v5.isSupportPaneScreen else nil
local isScreenSkippedByStack

if fFlagSplitPaneEnableStackVisibilityRules then
	isScreenSkippedByStack = v5.stackScreenRules.isScreenSkippedByStack
else
	isScreenSkippedByStack = nil
end

local useSplitLayoutStatus = if fFlagEnableSplitPane then v5.useSplitLayoutStatus else nil
local splitPaneNavigationLayout = if fFlagEnableSplitPane then v5.SplitPaneNavigationLayout else nil
local splitPaneStore = if fFlagEnableSplitPane then v5.SplitPaneStore else nil

local getTopOpaqueScreenIndex = if fFlagSplitPaneEnableStackVisibilityRules then v5.getTopOpaqueScreenIndex else nil

local getVisibleScreenIndices = if fFlagSplitPaneEnableStackVisibilityRules then v5.getVisibleScreenIndices else nil

local fFlagEnableOnScreenAPIIntegration = module5.FFlagEnableOnScreenAPIIntegration

local getOnScreenContextValue = if fFlagEnableOnScreenAPIIntegration then v5.getOnScreenContextValue else nil

local v6 = { overlayTransparency = 0.7, overlayColor3 = Color3.new(0, 0, 0) }

local function AppStackView(props)
	local v7 = useStackScreens({
		navigation = props.navigation,
		descriptors = props.descriptors
	})
	local v8

	if fFlagEnableSplitPane and fFlagEnableSplitPaneStackFallbackFix then
		v8 = useSignalState(splitPaneStore.getStore().getWasSplitPaneAvailable)
	else
		v8 = false
	end

	local v9

	if fFlagSplitPaneOpaqueExpandedPages then
		v9 = useSignalState(splitPaneStore.getStore().getSupportPaneMode)
	end

	local v10 = if fFlagSplitPaneOpaqueExpandedPages then v9 == supportPaneMode.Expanded else false
	local v11

	if not fFlagSplitPaneEnableStackVisibilityRules then
		local function fn()
			local v12 = 0
			local v13 = 0

			for i = #v7, 1, -1 do
				local descriptor = v7[i].descriptor

				local v14 = fFlagEnableSplitPane
					and (not fFlagEnableSplitPaneStackFallbackFix or v8)
					and isSupportPaneScreen(v7[i])
				local v15 = not (descriptor.options.transparent or descriptor.options.overlayEnabled)

				if v14 then
					if fFlagSplitPaneOpaqueExpandedPages and v10 then
						if v15 and v12 == 0 then
							v12 = i
						end
					else
						continue
					end
				end

				if v15 and v13 == 0 then
					v13 = i
				end

				local v16 = not (fFlagSplitPaneOpaqueExpandedPages and v10) or v12 ~= 0

				if v13 ~= 0 and v16 then
					break
				end
			end

			return {
				topMostOpaqueSceneIndex = v13,
				topMostOpaqueSupportSceneIndex = v12
			}
		end

		v11 = React.useMemo(fn, { v7, v8, if fFlagSplitPaneOpaqueExpandedPages then v10 else nil })
	end

	local v12

	if fFlagSplitPaneEnableStackVisibilityRules then
		v12 = React.useMemo(function()
			return getTopOpaqueScreenIndex(v7, v10, v8)
		end, { v7, v10, v8 })
	else
		v12 = v11.topMostOpaqueSceneIndex
	end

	local topMostOpaqueSupportSceneIndex

	if not fFlagSplitPaneEnableStackVisibilityRules then
		topMostOpaqueSupportSceneIndex = v11.topMostOpaqueSupportSceneIndex
	end

	local elements = {}

	local v13 = useSignalState(module4.GetDisplayStore().getDeviceSafePadding)

	local v14 = if fFlagEnableSplitPane then useSplitLayoutStatus(v7, v12) else nil
	local v15 = not (v14 == nil) and v14.isSplitLayoutEnabled
	local v16 = not (v14 == nil) and v14.isRouteActiveOnPane
	local v17

	if fFlagSplitPaneIneligibleStackFallback and v14 ~= nil then
		v17 = not v14.isSplitEnabled
	else
		v17 = false
	end

	local v18 = if fFlagSplitPaneEnableStackVisibilityRules then getVisibleScreenIndices(v7, v14) else nil

	local v19 = nil

	if fFlagEnableSplitPane then
		for i = #v7, 1, -1 do
			if
				v7[i].viewState ~= viewState.Closing
				and (fFlagEnableSplitPaneStackFallbackFix and not v8 or not isSupportPaneScreen(v7[i]))
			then
				v19 = v7[i]
				break
			end
		end
	else
		v19 = v7[#v7]
	end

	if v19 and not (fFlagEnableSplitPane and v15 and v16) then
		local options = v19.descriptor.options

		if options.absorbInput == nil or options.absorbInput then
			elements.AbsorbInput = React.createElement("TextButton", {
				Active = true,
				Selectable = options.absorbInputSelectable or false,
				AutoButtonColor = false,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Position = UDim2.fromOffset(0, -v13.top),
				Size = UDim2.new(1, v13.right, 1, v13.top + v13.bottom),
				Text = "",
				ZIndex = #v7 * 2 - 1
			})
		end

		if options.overlayEnabled then
			elements.Overlay = React.createElement("Frame", {
				Position = UDim2.fromOffset(0, -v13.top),
				Size = UDim2.new(1, v13.right, 1, v13.top + v13.bottom),
				BackgroundTransparency = options.overlayTransparency or v6.overlayTransparency,
				BackgroundColor3 = v6.overlayColor3,
				ClipsDescendants = true,
				BorderSizePixel = 0,
				ZIndex = #v7 * 2 - 1
			})
		end
	end

	for k, v20 in v7 do
		if fFlagSplitPaneEnableStackVisibilityRules then
			if isScreenSkippedByStack(v20, v14) then
				continue
			end
		elseif
			fFlagEnableSplitPane
			and (not fFlagEnableSplitPaneStackFallbackFix or v8)
			and not v17
			and not v15
			and isSupportPaneScreen(v20)
		then
			continue
		end

		local v21 = if fFlagEnableOnScreenAPIIntegration then getOnScreenContextValue(v14, k, v20) else nil

		local createElement = React.createElement
		local v23 = {
			isActive = k == #v7,
			descriptor = v20.descriptor,
			screenProps = props.screenProps,
			isVisible = 0,
			ZIndex = 0,
			onAnimationComplete = 0,
			onScreenContextValue = 0
		}
		local v24

		if fFlagSplitPaneEnableStackVisibilityRules then
			v24 = v18[k] == true
		elseif fFlagEnableSplitPane then
			if fFlagSplitPaneOpaqueExpandedPages and v10 and v16 and isSupportPaneScreen(v20) then
				v24 = topMostOpaqueSupportSceneIndex <= k
			else
				v24 = v15 and not (fFlagSplitPaneOpaqueExpandedPages and v10) and true or v12 <= k
			end
		else
			v24 = v12 <= k
		end

		v23.isVisible = v24

		v23.ZIndex = k * 2
		function v23.onAnimationComplete()
			if v20.viewState == viewState.Opening or v20.viewState == viewState.Opened then
				v20.setOpened()
			elseif v20.viewState == viewState.Closing then
				v20.setClosed()
			end
		end
		v23.onScreenContextValue = v21
		local element = createElement(module3, v23)

		elements[v20.descriptor.key] = element
	end

	if fFlagEnableSplitPane and v14 ~= nil and v14.isSplitLayoutEnabled then
		return React.createElement(splitPaneNavigationLayout, {
			screens = v7,
			cards = elements,
			paneIndices = v14.paneIndices,
			isRouteActiveOnPane = v14.isRouteActiveOnPane
		})
	end

	return React.createElement(React.Fragment, nil, elements)
end

return AppStackView
