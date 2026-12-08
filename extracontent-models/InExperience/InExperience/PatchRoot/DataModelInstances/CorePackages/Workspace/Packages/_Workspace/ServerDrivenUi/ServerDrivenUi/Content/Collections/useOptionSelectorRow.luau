local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local parent = ServerDrivenUi.Parent

local React = require(parent.React)
local Cryo = require(parent.Cryo)

local SduiCoreSystem = require(parent.SduiCoreSystem)
local SduiComponentType = SduiCoreSystem.SduiComponentType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

local SduiVariableItemWidthCarousel = require(ServerDrivenUi.Content.Collections.SduiVariableItemWidthCarousel)

local SharedFlags = require(parent.SharedFlags)
local FFlagSduiOptionSelectorFeed = SharedFlags.FFlagSduiOptionSelectorFeed
local SharedFlags2 = require(parent.SharedFlags)
local FFlagSduiOptionImpressionsEventName = SharedFlags2.FFlagSduiOptionImpressionsEventName
local SharedFlags3 = require(parent.SharedFlags)
local FFlagSduiOptionSelectorHeaderComponent = SharedFlags3.FFlagSduiOptionSelectorHeaderComponent
local SharedFlags4 = require(parent.SharedFlags)
local FFlagSduiSearchGuidedPills = SharedFlags4.FFlagSduiSearchGuidedPills
local SharedFlags5 = require(parent.SharedFlags)
local FFlagSduiChartsSortDetailGenreFilter = SharedFlags5.FFlagSduiChartsSortDetailGenreFilter
local SharedFlags6 = require(parent.SharedFlags)
local FFlagSduiOptionSelectorAnchorTag = SharedFlags6.FFlagSduiOptionSelectorAnchorTag

local SharedFlags7 = require(parent.SharedFlags)
local FFlagSduiOptionSelectorSkipSelectedRefresh = SharedFlags7.FFlagSduiOptionSelectorSkipSelectedRefresh

local function useOptionSelectorRow(props, p)
	local sduiContext = props.sduiContext

	local state, setState = React.useState(nil)
	local v

	if FFlagSduiOptionSelectorFeed and p then
		v = p.pendingOption
	end

	local v2 = v or state or props.selectedOption

	local ref = React.useRef(0)

	React.useEffect(function()
		setState(nil)
	end, { props.selectedOption })

	local useCallback = React.useCallback
	local function fn(selectedOption)
		if typeof(selectedOption) ~= "string" or selectedOption == "" then
			sduiContext.dependencies.logger.reportError(
				SduiErrorType.InvalidActionParams,
				{
					name = SduiComponentType.OptionSelectorCollection,
					message = `Invalid or missing option id: {selectedOption}`,
					propName = "optionId"
				},
				sduiContext.appPage
			)
			return
		end

		local v3

		if FFlagSduiOptionSelectorSkipSelectedRefresh then
			v3 = v2
		else
			v3 = state
		end

		if v3 == selectedOption then
			return
		end

		local v4 = FFlagSduiChartsSortDetailGenreFilter
			or FFlagSduiSearchGuidedPills
			or FFlagSduiOptionSelectorFeed and p ~= nil
		local current

		if v4 then
			current = nil
		else
			setState(selectedOption)

			ref.current += 1
			current = ref.current
		end

		local v5

		if FFlagSduiOptionSelectorFeed and p then
			v5 = p.activate(function()
				return props.onOptionActivated(nil, nil, { selectedOption = selectedOption })
			end, selectedOption)
		else
			v5 = props.onOptionActivated(nil, nil, { selectedOption = selectedOption })
		end

		if v4 then
			if v5 == nil then
				return
			end

			setState(selectedOption)

			ref.current += 1
			current = ref.current
		end

		if typeof(v5) == "table" and typeof(v5.finally) == "function" then
			v5:finally(function()
				if ref.current == current then
					setState(nil)
				end
			end)
			return
		end

		sduiContext.dependencies.logger.reportError(
			SduiErrorType.InvalidActionParams,
			{
				name = SduiComponentType.OptionSelectorCollection,
				message = "onOptionActivated did not return a refresh promise",
				propName = "onOptionActivated"
			},
			sduiContext.appPage
		)
		setState(nil)
	end

	local onOptionActivated = props.onOptionActivated
	local v3

	if not FFlagSduiOptionSelectorSkipSelectedRefresh then
		v3 = state
	end

	local v4

	if FFlagSduiOptionSelectorSkipSelectedRefresh then
		v4 = v2
	end

	local v5

	if FFlagSduiOptionSelectorFeed then
		v5 = p
	end

	local v6 = useCallback(fn, { onOptionActivated, sduiContext, v3, ref, v4, v5 })

	local items, itemTags = React.useMemo(function()
		if not (props.optionItemConfigs and props.optionsData) then
			sduiContext.dependencies.logger.reportError(SduiErrorType.InvalidProps, {
				componentType = SduiComponentType.OptionSelectorCollection,
				message = `Missing {props.optionItemConfigs and "optionsData" or "optionItemConfigs"} prop`,
				propName = props.optionItemConfigs and "optionsData" or "optionItemConfigs"
			}, sduiContext.appPage)

			return {}
		end

		local anchorTags = FFlagSduiOptionSelectorAnchorTag and {} or nil
		local clones = {}

		for k, optionItemConfig in props.optionItemConfigs do
			local v7 = props.optionsData[k]
			local id

			if v7 then
				id = v7.id
			else
				id = nil
			end

			if FFlagSduiOptionSelectorAnchorTag and anchorTags then
				local anchorTag

				if v7 then
					anchorTag = v7.anchorTag
				end

				if anchorTag == "" then
					anchorTag = nil
				end

				anchorTags[k] = anchorTag
			end

			local clone = table.clone(optionItemConfig)

			local join = Cryo.Dictionary.join
			local props2 = optionItemConfig.props or {}
			local v8 = {
				isChecked = id ~= nil and id == v2,
				onActivated = 0
			}

			function v8.onActivated()
				v6(id)
			end

			clone.props = join(props2, v8)

			table.insert(clones, clone)
		end

		if FFlagSduiOptionSelectorAnchorTag then
			return clones, anchorTags
		end

		return clones, nil
	end, { props.optionItemConfigs, props.optionsData, v2, v6 })

	local createElement = React.createElement
	local v7 = {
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
	local debugName

	if props.debugName then
		debugName = `{props.debugName}.OptionSelector`
	end

	v7.debugName = debugName
	v7.index = props.index
	v7.layoutOrder = FFlagSduiOptionSelectorFeed and props.layoutOrder or 1
	local impressionEventName

	if FFlagSduiOptionImpressionsEventName then
		impressionEventName = props.optionImpressionEventName
	end

	v7.impressionEventName = impressionEventName
	local skipItemImpressionsLog

	if FFlagSduiOptionImpressionsEventName then
		skipItemImpressionsLog = props.skipOptionItemImpressionsLog
	end

	v7.skipItemImpressionsLog = skipItemImpressionsLog

	v7.scrollViewPositionChangedSignal = props.scrollViewPositionChangedSignal
	v7.verticalScrollingFrameRef = props.verticalScrollingFrameRef
	v7.selectionOrderBase = props.selectionOrderBase
	v7.startRow = props.startRow
	v7.numUpdatesToDelayImpressions = props.numUpdatesToDelayImpressions
	v7.appCompositionEnabled = props.appCompositionEnabled

	v7.items = items

	if not FFlagSduiOptionSelectorAnchorTag then
		itemTags = nil
	end

	v7.itemTags = itemTags
	v7.itemHeight = props.itemHeight
	v7.itemPadding = props.itemPadding

	v7.scrollButtonsEnabled = props.scrollButtonsEnabled
	local headerComponent

	if FFlagSduiOptionSelectorHeaderComponent then
		headerComponent = props.headerComponent
	end

	v7.headerComponent = headerComponent
	v7.title = props.title
	local subtitle

	if FFlagSduiOptionSelectorFeed then
		subtitle = props.subtitle
	end

	v7.subtitle = subtitle
	return createElement(SduiVariableItemWidthCarousel, v7), state ~= nil
end

return useOptionSelectorRow
