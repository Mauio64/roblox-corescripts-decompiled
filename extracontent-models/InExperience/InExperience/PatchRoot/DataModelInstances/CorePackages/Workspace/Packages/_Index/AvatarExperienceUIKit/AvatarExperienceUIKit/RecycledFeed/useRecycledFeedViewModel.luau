local parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent

local React = require(parent.React)
local ViewRecycler = require(parent.ViewRecycler)

require(script.Parent.RecycledFeedTypes)
local RecycledFeedRow = require(script.Parent.RecycledFeedRow)
require(script.Parent.RecycledFeedRowContext)
local useInitialScrollOffset = require(script.Parent.useInitialScrollOffset)
local useRecycledFeedHandle = require(script.Parent.useRecycledFeedHandle)

local v = { readiness = ViewRecycler.RecyclableViewReadiness.ReadyOnCommit }

local v2 = {
	recordMeasurementAndShouldUpdateEstimates = function(_: number): boolean
		return false
	end
}

local function getItemKey(p)
	return p.key
end

local itemTypesByKind = {}
local function getItemType(p)
	local itemType = itemTypesByKind[p.kind]

	if itemType == nil then
		itemType = ViewRecycler.createRecyclableView(RecycledFeedRow, v)
		itemTypesByKind[p.kind] = itemType
	end

	return itemType
end

local function buildRows(items, current)
	local rowItems = table.create(#items)
	local v3 = current ~= nil
	local itemsByKey = {}
	local rowItemsByKey = {}

	local duplicateKeys = {}

	for _, item in items do
		if itemsByKey[item.key] == nil then
			local v4

			if current then
				v4 = current.rowItemsByKey[item.key]
			end

			if v4 == nil or v4.kind ~= item.kind then
				v4 = table.freeze({ key = item.key, kind = item.kind })
			end

			table.insert(rowItems, v4)

			if v3 and current.rowItems[#rowItems] ~= v4 then
				v3 = false
			end

			rowItemsByKey[item.key] = v4
			itemsByKey[item.key] = item
		else
			table.insert(duplicateKeys, item.key)
		end
	end

	if v3 and #current.rowItems ~= #rowItems then
		v3 = false
	end

	if v3 then
		rowItems = current.rowItems
	end

	return {
		rowItems = rowItems,
		rowItemsByKey = rowItemsByKey,
		itemsByKey = itemsByKey,
		duplicateKeys = duplicateKeys
	}
end

local function reportMeasurements(p, callback) -- 1 equivalent call inferred from this helper
	local clone = table.clone(p)
	function clone.updateItemMeasurement(p2)
		local v3 = p.updateItemMeasurement(p2)

		if v3.accepted then
			callback(p2)
		end

		return v3
	end

	return clone
end

local function useRecycledFeedViewModel(data)
	local ref = React.useRef(true)
	React.useEffect(function()
		return function()
			ref.current = false
		end
	end, {})

	local ref2 = React.useRef(nil)
	local current4 = React.useMemo(function()
		return buildRows(data.items, ref2.current)
	end, { data.items })
	React.useLayoutEffect(function()
		ref2.current = current4
	end, { current4 })
	React.useEffect(function()
		for _, duplicateKey in current4.duplicateKeys do
			warn(`RecycledFeed: dropped an item with duplicate key "{duplicateKey}"`)
		end
	end, { current4.duplicateKeys })
	local rowItems = current4.rowItems

	local ref3 = React.useRef(nil)
	local v3 = useInitialScrollOffset(data.initialScrollOffset, rowItems, ref3)
	local onRowMeasured = v3.onRowMeasured

	local state, setState = React.useState(false)
	local ref4 = React.useRef(false)
	local v4 = React.useCallback(function(p)
		if not ref4.current and p.length > 0 then
			ref4.current = true
			task.defer(function()
				if ref.current then
					setState(true)
				end
			end)
		end

		onRowMeasured(p.itemKey)
	end, { onRowMeasured })

	local ref5 = React.useRef(nil)
	local v5

	if data.estimatedRowLength == nil then
		v5 = ref5.current
	else
		v5 = math.max(1, (math.round(data.estimatedRowLength)))
	end

	React.useLayoutEffect(function()
		ref5.current = v5
	end, { v5 })

	local propagateEstimates = data.propagateEstimates ~= false
	local layout = React.useMemo(function()
		if v5 == nil then
			return nil
		end

		local measured = ViewRecycler.Layout.measured
		local v6 = { estimatedItemLength = v5, estimationPolicy = nil }
		local estimationPolicy

		if not propagateEstimates then
			estimationPolicy = v2
		end

		v6.estimationPolicy = estimationPolicy
		return reportMeasurements(measured(v6), v4) -- inferred equivalent call
	end, { v5, propagateEstimates, v4 })
	React.useEffect(function()
		return function()
			if layout then
				layout.destroy()
			end
		end
	end, { layout })

	local ref6 = React.useRef(nil)
	React.useLayoutEffect(function()
		local current = ref6.current
		ref6.current = nil
		local current2 = ref3.current

		if current ~= nil and current2 ~= nil then
			current2.restoreScrollAnchorSnapshot(current)
		end

		return function()
			local current3 = ref3.current
			local current5

			if current3 then
				current5 = current3.captureScrollAnchorSnapshot()
			end

			ref6.current = current5
		end
	end, { layout })

	local v6 = React.useMemo(function()
		return { items = rowItems, getItemKey = getItemKey }
	end, { rowItems })

	local scrollingFrameRef = useRecycledFeedHandle(ref3, data.feedRef, data.scrollingFrameRef)

	local ref7 = React.useRef(false)

	local requestImpressionsSignal = data.requestImpressionsSignal
	local ref8 = React.useRef(false)
	local onRowCommitted = React.useCallback(function()
		if requestImpressionsSignal == nil or ref8.current then
			return
		end

		ref8.current = true
		task.defer(function()
			ref8.current = false

			if ref.current and ref7.current then
				requestImpressionsSignal:fire()
			end
		end)
	end, { requestImpressionsSignal })

	local onVisibleRangeChanged = v3.onVisibleRangeChanged
	local onVisibleRangeChanged2 = React.useCallback(function(p)
		onVisibleRangeChanged(p)
		onRowCommitted()
	end, { onVisibleRangeChanged, onRowCommitted })

	local endReachedThreshold = React.useMemo(function()
		if data.endReachedThreshold == nil then
			return nil
		end

		return { viewportFraction = data.endReachedThreshold }
	end, { data.endReachedThreshold })

	local hideUntilMeasured = data.hideUntilMeasured ~= false
	local v7 = (state or not hideUntilMeasured) and not v3.isRestoring or #rowItems == 0
	React.useLayoutEffect(function()
		ref7.current = v7
	end, { v7 })

	React.useEffect(function()
		if v7 then
			onRowCommitted()
		end
	end, { v7, onRowCommitted })

	local rowContext = React.useMemo(function()
		return {
			rowViews = data.rowViews,
			itemsByKey = current4.itemsByKey,
			clearRemovedRows = data.clearRemovedRows == true,
			onRowCommitted = onRowCommitted
		}
	end, { data.rowViews, current4.itemsByKey, data.clearRemovedRows, onRowCommitted })

	local scrollingFrameProps = React.useMemo(function()
		return {
			Name = data.scrollingFrameName,
			Visible = v7,
			Selectable = false,
			ClipsDescendants = false,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 0,
			ElasticBehavior = Enum.ElasticBehavior.Always,
			ScrollingEnabled = data.scrollingEnabled
		}
	end, { data.scrollingFrameName, v7, data.scrollingEnabled })

	return {
		data = v6,
		layout = layout,
		itemType = getItemType,
		overscan = math.max(0, data.overscan or 2),
		listRef = ref3,
		scrollingFrameRef = scrollingFrameRef,
		scrollingFrameProps = scrollingFrameProps,
		onScrollOffsetChanged = data.onScroll,
		onVisibleRangeChanged = onVisibleRangeChanged2,
		onEndReached = data.onEndReached,
		endReachedThreshold = endReachedThreshold,
		tag = data.tag,
		horizontalPadding = data.horizontalPadding or 0,
		clipsDescendants = data.clipsDescendants ~= false,
		rowContext = rowContext,
		Size = data.Size,
		LayoutOrder = data.LayoutOrder
	}
end

return useRecycledFeedViewModel
