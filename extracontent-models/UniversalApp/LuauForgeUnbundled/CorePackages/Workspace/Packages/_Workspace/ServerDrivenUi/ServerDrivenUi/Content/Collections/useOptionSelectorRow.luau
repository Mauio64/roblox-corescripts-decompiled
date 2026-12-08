local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/React")
local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/Cryo")

local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SduiCoreSystem")
local sduiComponentType = SduiCoreSystem.SduiComponentType
local sduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

local SduiVariableItemWidthCarousel = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/ServerDrivenUi/Content/Collections/SduiVariableItemWidthCarousel")

local fFlagSduiOptionSelectorFeed = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagSduiOptionSelectorFeed
local fFlagSduiOptionImpressionsEventName = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagSduiOptionImpressionsEventName
local fFlagSduiOptionSelectorHeaderComponent = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagSduiOptionSelectorHeaderComponent
local fFlagSduiSearchGuidedPills = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagSduiSearchGuidedPills
local fFlagSduiChartsSortDetailGenreFilter = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagSduiChartsSortDetailGenreFilter
local fFlagSduiOptionSelectorAnchorTag = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagSduiOptionSelectorAnchorTag

local fFlagSduiOptionSelectorSkipSelectedRefresh = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagSduiOptionSelectorSkipSelectedRefresh

local function useOptionSelectorRow(props, p2)
	local sduiContext = props.sduiContext

	local state, setState = React.useState(nil)

	local v6 = (if fFlagSduiOptionSelectorFeed and p2 then p2.pendingOption else nil)
		or state
		or props.selectedOption

	local ref = React.useRef(0)

	React.useEffect(function()
		setState(nil)
	end, { props.selectedOption })

	local useCallback = React.useCallback
	local function fn(value)
		if typeof(value) ~= "string" or value == "" then
			sduiContext.dependencies.logger.reportError(
				sduiErrorType.InvalidActionParams,
				{
					name = sduiComponentType.OptionSelectorCollection,
					message = `Invalid or missing option id: {value}`,
					propName = "optionId"
				},
				sduiContext.appPage
			)
			return
		end

		local v7 = if fFlagSduiOptionSelectorSkipSelectedRefresh then v6 else state

		if v7 == value then
			return
		end

		local v8 = fFlagSduiChartsSortDetailGenreFilter
			or fFlagSduiSearchGuidedPills
			or fFlagSduiOptionSelectorFeed and p2 ~= nil
		local current

		if v8 then
			current = nil
		else
			setState(value)

			ref.current += 1
			current = ref.current
		end

		local v9

		if fFlagSduiOptionSelectorFeed and p2 then
			v9 = p2.activate(function()
				return props.onOptionActivated(nil, nil, { selectedOption = value })
			end, value)
		else
			v9 = props.onOptionActivated(nil, nil, { selectedOption = value })
		end

		if v8 then
			if v9 == nil then
				return
			end

			setState(value)

			ref.current += 1
			current = ref.current
		end

		if typeof(v9) == "table" and typeof(v9.finally) == "function" then
			v9:finally(function()
				if ref.current == current then
					setState(nil)
				end
			end)
			return
		end

		sduiContext.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{
				name = sduiComponentType.OptionSelectorCollection,
				message = "onOptionActivated did not return a refresh promise",
				propName = "onOptionActivated"
			},
			sduiContext.appPage
		)
		setState(nil)
	end

	local onOptionActivated = props.onOptionActivated
	local v8 = if not fFlagSduiOptionSelectorSkipSelectedRefresh then state else nil
	local v9 = if fFlagSduiOptionSelectorSkipSelectedRefresh then v6 else nil
	local v11 = useCallback(fn, {
		onOptionActivated,
		sduiContext,
		v8,
		ref,
		v9,
		if fFlagSduiOptionSelectorFeed then p2 else nil
	})

	local v12, v13 = React.useMemo(function()
		if not (props.optionItemConfigs and props.optionsData) then
			sduiContext.dependencies.logger.reportError(sduiErrorType.InvalidProps, {
				componentType = sduiComponentType.OptionSelectorCollection,
				message = `Missing {props.optionItemConfigs and "optionsData" or "optionItemConfigs"} prop`,
				propName = props.optionItemConfigs and "optionsData" or "optionItemConfigs"
			}, sduiContext.appPage)

			return {}
		end

		local anchorTags = fFlagSduiOptionSelectorAnchorTag and {} or nil
		local clones = {}

		for k, optionItemConfig in props.optionItemConfigs do
			local v14 = props.optionsData[k]
			local id = if v14 then v14.id else nil

			if fFlagSduiOptionSelectorAnchorTag and anchorTags then
				local anchorTag = if v14 then v14.anchorTag else nil

				if anchorTag == "" then
					anchorTag = nil
				end

				anchorTags[k] = anchorTag
			end

			local clone = table.clone(optionItemConfig)

			local join = Cryo.Dictionary.join
			local props2 = optionItemConfig.props or {}
			local v15 = {
				isChecked = id ~= nil and id == v6,
				onActivated = 0
			}

			function v15.onActivated()
				v11(id)
			end

			clone.props = join(props2, v15)

			table.insert(clones, clone)
		end

		if fFlagSduiOptionSelectorAnchorTag then
			return clones, anchorTags
		end

		return clones, nil
	end, { props.optionItemConfigs, props.optionsData, v6, v11 })

	local createElement = React.createElement
	local v15 = {
		sduiContext = sduiContext,
		analyticsContext = props.analyticsContext,
		componentConfig = props.componentConfig,
		debugName = 0,
		index = 0,
		layoutOrder = 0,
		impressionEventName = 0,
		skipItemImpressionsLog = 0,
		scrollViewPositionChangedSignal = 0,
		verticalScrollingFrameRef = 0,
		selectionOrderBase = 0,
		startRow = 0,
		numUpdatesToDelayImpressions = 0,
		appCompositionEnabled = 0,
		items = 0,
		itemTags = 0,
		itemHeight = 0,
		itemPadding = 0,
		sideMargin = 0,
		scrollButtonsEnabled = 0,
		headerComponent = 0,
		title = 0,
		subtitle = 0
	}
	local v16 = if props.debugName then `{props.debugName}.OptionSelector` else nil
	v15.debugName = v16
	v15.index = props.index
	v15.layoutOrder = fFlagSduiOptionSelectorFeed and props.layoutOrder or 1
	local v17 = if fFlagSduiOptionImpressionsEventName then props.optionImpressionEventName else nil
	v15.impressionEventName = v17

	local v18 = if fFlagSduiOptionImpressionsEventName then props.skipOptionItemImpressionsLog else nil
	v15.skipItemImpressionsLog = v18

	v15.scrollViewPositionChangedSignal = props.scrollViewPositionChangedSignal
	v15.verticalScrollingFrameRef = props.verticalScrollingFrameRef
	v15.selectionOrderBase = props.selectionOrderBase
	v15.startRow = props.startRow
	v15.numUpdatesToDelayImpressions = props.numUpdatesToDelayImpressions
	v15.appCompositionEnabled = props.appCompositionEnabled

	v15.items = v12

	if not fFlagSduiOptionSelectorAnchorTag then
		v13 = nil
	end

	v15.itemTags = v13
	v15.itemHeight = props.itemHeight
	v15.itemPadding = props.itemPadding

	v15.scrollButtonsEnabled = props.scrollButtonsEnabled
	local v19 = if fFlagSduiOptionSelectorHeaderComponent then props.headerComponent else nil
	v15.headerComponent = v19
	v15.title = props.title
	local v20 = if fFlagSduiOptionSelectorFeed then props.subtitle else nil
	v15.subtitle = v20
	return createElement(SduiVariableItemWidthCarousel, v15), state ~= nil
end

return useOptionSelectorRow
