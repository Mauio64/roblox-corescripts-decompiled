local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/React")
local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/Cryo")
local useTokens = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/Foundation").Hooks.useTokens

local sduiPlaceholderWrapper = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SduiSharedContent").SduiPlaceholderWrapper
local fFlagSduiOptionSelectorFeed = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagSduiOptionSelectorFeed
local useOptionSelectorRow = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/ServerDrivenUi/Content/Collections/useOptionSelectorRow")

local function SduiOptionSelectorCollection(props)
	local v5 = useTokens()
	local paddingBetweenOptionSelectorAndCollection = props.paddingBetweenOptionSelectorAndCollection
		or v5.Size.Size_400
	local v6

	if fFlagSduiOptionSelectorFeed then
		v6 = Cryo.Dictionary.join(props, { layoutOrder = Cryo.None })
	else
		v6 = props
	end

	local v7, v8 = useOptionSelectorRow(v6)

	local v9 = React.useMemo(function()
		local extraLocalProps = props.collectionComponent.props
			and props.collectionComponent.props.extraLocalProps
			or {}

		return React.cloneElement(props.collectionComponent, {
			extraLocalProps = Cryo.Dictionary.join(extraLocalProps, {
				index = props.index,
				scrollViewPositionChangedSignal = props.scrollViewPositionChangedSignal,
				verticalScrollingFrameRef = props.verticalScrollingFrameRef,
				selectionOrderBase = props.selectionOrderBase,
				startRow = props.startRow,
				numUpdatesToDelayImpressions = props.numUpdatesToDelayImpressions,
				appCompositionEnabled = props.appCompositionEnabled
			})
		})
	end, {
		props.collectionComponent,
		props.index,
		props.scrollViewPositionChangedSignal,
		props.verticalScrollingFrameRef,
		props.selectionOrderBase,
		props.startRow,
		props.numUpdatesToDelayImpressions,
		props.appCompositionEnabled
	})

	return React.createElement("Frame", {
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = props.layoutOrder,
		Size = UDim2.fromScale(1, 0)
	}, {
		UIListLayout = React.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, paddingBetweenOptionSelectorAndCollection)
		}),
		OptionSelector = v7,
		Collection = React.createElement(sduiPlaceholderWrapper, {
			isPlaceholder = v8,
			layoutOrder = 2,
			transitionDurationSeconds = props.placeholderTransitionDurationSeconds,
			mountRealDuringPlaceholder = false,
			real = v9,
			placeholder = props.placeholderCollectionComponent
		})
	})
end

return React.memo(SduiOptionSelectorCollection)
