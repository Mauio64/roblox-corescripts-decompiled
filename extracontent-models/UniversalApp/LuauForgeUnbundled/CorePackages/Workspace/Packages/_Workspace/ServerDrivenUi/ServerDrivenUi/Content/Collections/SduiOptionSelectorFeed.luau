local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/Promise")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/React")
local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SduiCoreSystem")
local sduiVerticalFeed = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SduiSharedContent").SduiVerticalFeed
local OptionSelectorFeedContext = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/ServerDrivenUi/Content/Collections/OptionSelectorFeedContext")

local v5 = { optionId = nil }

local function isVisible(current): boolean
	local instance = current

	while instance do
		if
			instance:IsA("GuiObject") and not instance.Visible
			or instance:IsA("LayerCollector") and not instance.Enabled
		then
			return false
		end

		instance = instance.Parent
	end

	return current.Parent ~= nil
end

local function SduiOptionSelectorFeed(props)
	local ref = React.useRef(nil)
	local scrollingFrameRef = props.scrollingFrameRef or ref
	local ref2 = React.useRef(false)
	local ref3 = React.useRef(0)
	local ref4 = React.useRef(false)
	local state, setState = React.useState(0)
	local state2, setState2 = React.useState(v5)
	local optionId = state2.optionId
	local pendingFeedItems = props.pendingFeedItems
	local v6 = not (pendingFeedItems == nil) and #pendingFeedItems > 0
	local resetScrollOnSelection = props.resetScrollOnSelection == true
	local sduiContext = props.sduiContext

	React.useLayoutEffect(function()
		ref4.current = true
		return function()
			ref4.current = false
		end
	end, {})

	local v7 = React.useCallback(function(callback, p2)
		if ref2.current then
			return nil
		end

		ref2.current = true
		local success, result = pcall(callback)

		if success then
			if not Promise.is(result) then
				ref2.current = false
				return result
			end

			ref3.current += 1
			local current = ref3.current

			if v6 and p2 then
				setState2({ optionId = p2 })
			end

			result:andThen(function(p3)
				if ref4.current and resetScrollOnSelection and p3 ~= nil and p3 ~= false then
					setState(current)
				end
			end, function() end)
			result:finally(function()
				ref2.current = false

				if ref4.current and v6 and p2 then
					setState2(v5)
				end
			end)
			return result
		end

		ref2.current = false
		sduiContext.dependencies.logger.reportError(
			SduiCoreSystem.SduiErrors.SduiErrorType.FailedToExecuteAction,
			{
				name = SduiCoreSystem.SduiComponentType.OptionSelectorFeed,
				message = SduiCoreSystem.SduiParseHelpers.stringifyValue(result)
			},
			sduiContext.appPage
		)
		return nil
	end, { resetScrollOnSelection, v6, sduiContext })

	local v8 = React.useCallback(function()
		local current = scrollingFrameRef.current

		if current and isVisible(current) then
			current.CanvasPosition = Vector2.zero
		end
	end, { scrollingFrameRef })

	React.useLayoutEffect(function()
		if optionId == nil and state ~= 0 and resetScrollOnSelection and ref3.current == state then
			v8()
		end
	end, { state, resetScrollOnSelection, v8, optionId })

	React.useEffect(function()
		if optionId then
			v8()
		end
	end, { optionId, v8 })

	local clone = table.clone(props)
	clone.ownedScrollingFrameRef = ref

	if optionId and v6 then
		clone.loadingFeedItems = pendingFeedItems
		clone.onScrollToEnd = nil
		clone.gapAfterFirstFeedItem = props.pendingGapAfterFirstFeedItem
	end

	local v9 = React.useMemo(function()
		return { activate = v7, pendingOption = optionId }
	end, { v7, optionId })
	return React.createElement(
		OptionSelectorFeedContext.Provider,
		{ value = v9 },
		React.createElement(sduiVerticalFeed, clone)
	)
end

return React.memo(SduiOptionSelectorFeed)
