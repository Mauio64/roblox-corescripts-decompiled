local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local parent = RecycledInlineLayout.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local Signals = require(parent.Signals)

local RunService = game:GetService("RunService")
local ViewRecyclerReact = require(parent.ViewRecyclerReact)

local Reactive = require(RecycledInlineLayout.Utils.Reactive)
require(RecycledInlineLayout.Types)
local ViewTypes = require(RecycledInlineLayout.Adapter.ViewTypes)
local flatten = require(RecycledInlineLayout.Layout.flatten)
local layout = require(RecycledInlineLayout.Layout.layout)
local measureText = require(RecycledInlineLayout.Measure.measureText)
local uiScale = require(RecycledInlineLayout.Utils.uiScale)
local Reconcile = require(RecycledInlineLayout.Layout.Reconcile)
local warnOnce = require(RecycledInlineLayout.Utils.warnOnce)

local frozen = table.freeze({})

local function createSpanStore(definition)
	local signals = {}
	local v = {}

	for k, v2 in definition.state do
		local signal, v3 = Signals.createSignal(v2)
		signals[k] = signal
		v[k] = v3
	end

	return {
		getters = signals,
		set = function(p: string, p2)
			local v2 = v[p]
			assert(v2 ~= nil, `{definition.name} has no Span state "{p}"`)
			v2(p2)
		end
	}
end

local function createLayoutController(inputs, p, callback)
	local signal, setWidth = Signals.createSignal(0)
	local signal2, v = Signals.createSignal(0)
	local v2 = {}
	local v3 = {}
	local v4 = {}

	local v5 = {}

	local v6 = {}
	local v7 = {}

	local v8 = {}
	local v9 = {}
	local v10 = {}
	local sizesByLeafKey = {}
	local signal3, v11 = Signals.createSignal(0)
	local flag = false

	local v12 = nil

	local function sameLayoutProps(props, props2, p2): boolean
		for k, item in props do
			if item.layout ~= "none" and not item.equals(props2[k], p2[k]) then
				return false
			end
		end

		return true
	end

	local function reportedSize(p2: string, props) -- 2 equivalent calls inferred from this helper
		local v13 = v8[p2]
		local v14 = v10[p2]

		if v13 == nil or v14 == nil or not sameLayoutProps(v14.definition.props, v13.props, props) then
			return nil
		end

		return v13.size
	end

	local function scheduleRelayout() -- 2 equivalent calls inferred from this helper
		if flag then
			return
		end

		flag = true
		task.defer(function()
			flag = false
			v11(function(p2)
				return p2 + 1
			end)
		end)
	end

	local function reporterFor(p2: string)
		local v13 = v9[p2]

		if v13 == nil then
			v13 = function(size: Vector2)
				local v14 = v10[p2]

				if v14 == nil then
					return
				end

				local v15 = reportedSize(p2, v14.props) -- inferred equivalent call
				v8[p2] = { size = size, props = v14.props }

				if v15 == size or v15 == nil and sizesByLeafKey[p2] == size then
					return
				end

				scheduleRelayout() -- inferred equivalent call
			end
			v9[p2] = v13
		end

		return v13
	end

	local function syncSubscriptions(callbackSet)
		for k in callbackSet do
			if v2[k] == nil then
				v2[k] = React.__subscribeToBinding(k, function()
					v(function(p2)
						return p2 + 1
					end)
				end)
			end
		end

		for k, v13 in v2 do
			if callbackSet[k] then
				continue
			end

			v13()
			v2[k] = nil
		end
	end

	local function trampolineFor(p2: string) -- 1 equivalent call inferred from this helper
		local v13 = v7[p2]

		if v13 == nil then
			v13 = function(...)
				local v14 = v6[p2]

				if v14 == nil then
					return nil
				end

				return v14(...)
			end

			v7[p2] = v13
		end

		return v13
	end

	local function withTrampolines(p2: string, props, props2)
		local v13 = nil

		for k, item in props do
			if not (item.delivery == "callback" and props2[k] ~= nil) then
				continue
			end

			v13 = v13 or table.clone(props2)
			v13[k] = trampolineFor(("%*\0%*"):format(p2, k)) -- inferred equivalent call
		end

		return v13 or props2
	end

	local function recordCallbacks(items)
		local set = {}
		local function record(key: string, props, props2)
			for k, item in props do
				if item.delivery ~= "callback" then
					continue
				end

				local formatted = ("%*\0%*"):format(key, k)
				v6[formatted] = props2[k]
				set[formatted] = true
			end
		end

		for _, item in items do
			if item.type ~= "Leaf" then
				continue
			end

			record(item.key, item.definition.props, item.props)

			for _, span in item.spans do
				record(span.key, span.definition.props, span.props)
			end
		end

		for k in v6 do
			if set[k] then
				continue
			end

			v6[k] = nil
			v7[k] = nil
		end
	end

	local function rowsFor(key: string, rows, p2)
		p2[key] = true
		local selected = v5[key]

		if selected == nil then
			local binding, set = React.createBinding(rows)
			selected = { binding = binding, set = set, capacity = 0 }
			v5[key] = selected
		else
			selected.set(rows)
		end

		selected.capacity = math.max(selected.capacity, #rows)
		return selected
	end

	local function spanStoreFor(span, p2) -- 1 equivalent call inferred from this helper
		p2[span.key] = true
		local v13 = v3[span.key]

		if v13 == nil then
			v13 = createSpanStore(span.definition)
			v3[span.key] = v13
		end

		return v13
	end

	local function sameProps(specs, props, props2): boolean -- 1 equivalent call inferred from this helper
		for k, item in specs do
			if not item.equals(props[k], props2[k]) then
				return false
			end
		end

		return true
	end

	local function cachedItem(key: string, data, p2)
		p2[key] = true
		local v13 = v4[key]

		if
			v13 ~= nil
			and v13.specs == data.specs
			and v13.spanState == data.spanState
			and v13.rows == data.rows
			and v13.rowCapacity == data.rowCapacity
			and v13.reportSize == data.reportSize
			and sameProps(data.specs, v13.props, data.props) -- inferred equivalent call
		then
			return v13
		end

		v4[key] = data
		return data
	end

	local function toSlots(p2)
		local slots = table.create(#p2.fragments + #p2.decorations)

		local v13 = {}
		local v14 = {}
		local v15 = {}

		for _, decoration in p2.decorations do
			local v16 = spanStoreFor(decoration.span, v13) -- inferred equivalent call
			local v17 = rowsFor(decoration.key, decoration.rows, v14)
			local span = decoration.span
			table.insert(slots, {
				key = decoration.key,
				viewType = ViewTypes.getViewType(decoration.definition),
				item = cachedItem(decoration.key, {
					key = decoration.key,
					kind = decoration.definition.name,
					specs = span.definition.props,
					props = withTrampolines(span.key, span.definition.props, span.props),
					spanState = v16.getters,
					setSpanState = v16.set,
					rows = v17.binding,
					rowCapacity = v17.capacity,
					diagnostics = inputs.emit
				}, v15),
				position = decoration.position,
				size = decoration.size,
				zIndex = 1
			})
		end

		for _, fragment in p2.fragments do
			local v16 = {
				key = fragment.key,
				viewType = ViewTypes.getViewType(fragment.definition),
				item = 0,
				position = 0,
				size = 0,
				zIndex = 2
			}
			local key = fragment.key
			local v17 = {
				key = fragment.key,
				kind = fragment.definition.name,
				specs = fragment.definition.props,
				props = withTrampolines(fragment.leafKey, fragment.definition.props, fragment.props),
				reportSize = 0,
				diagnostics = 0
			}
			local reportSize

			if fragment.definition.split == nil and v10[fragment.leafKey] ~= nil then
				local leafKey = fragment.leafKey
				reportSize = v9[leafKey]

				if reportSize == nil then
					reportSize = function(size: Vector2)
						local v18 = v10[leafKey]

						if v18 == nil then
							return
						end

						local v19 = reportedSize(leafKey, v18.props) -- inferred equivalent call
						v8[leafKey] = { size = size, props = v18.props }

						if v19 == size or v19 == nil and sizesByLeafKey[leafKey] == size then
							return
						end

						scheduleRelayout() -- inferred equivalent call
					end
					v9[leafKey] = reportSize
				end
			end

			v17.reportSize = reportSize

			v17.diagnostics = inputs.emit
			v16.item = cachedItem(key, v17, v15)

			v16.position = fragment.position
			v16.size = fragment.size
			table.insert(slots, v16)
		end

		for k in v4 do
			if not v15[k] then
				v4[k] = nil
			end
		end

		for k in v3 do
			if not v13[k] then
				v3[k] = nil
			end
		end

		for k in v5 do
			if not v14[k] then
				v5[k] = nil
			end
		end

		return slots
	end

	return {
		run = function(p2, p3: number, tokens)
			local elements = inputs.elements(p2)
			local sizing = inputs.sizing(p2)
			local alignment = inputs.alignment(p2)
			local padding = inputs.padding(p2)
			signal2(p2)
			local reportVersion = signal3(p2)

			local callbackSet = {}
			local function read(maxWidth) -- 1 equivalent call inferred from this helper
				if Reactive.isBinding(maxWidth) then
					callbackSet[maxWidth] = true
					return maxWidth:getValue()
				end

				if Reactive.isSignal(maxWidth) then
					return maxWidth(p2)
				end

				return maxWidth
			end

			local items = flatten(elements, read)
			table.clear(v10)

			for _, v13 in items do
				if v13.type == "Leaf" then
					v10[v13.key] = v13
				end
			end

			for k in v8 do
				if v10[k] == nil then
					v8[k] = nil
				end
			end

			for k in v9 do
				if v10[k] == nil then
					v9[k] = nil
				end
			end

			local width

			if sizing.fit then
				width = read(sizing.maxWidth) or 0 -- inferred equivalent call
			else
				width = signal(p2)
			end

			syncSubscriptions(callbackSet)

			if width <= 0 then
				return
			end

			if padding then
				p3 = padding.Offset
			end

			local v13

			if v12 == nil then
				v13 = false
			elseif v12.width == width then
				v13 = true
			else
				v13 = not v12.result.wrapped

				if v13 then
					if v12.result.naturalWidth <= width then
						v13 = sizing.fit or alignment == nil or alignment == Enum.HorizontalAlignment.Left
					else
						v13 = false
					end
				end
			end

			if v12 == nil then
				v13 = false
			elseif v13 then
				if
					v12.fit == sizing.fit
					and v12.mergeText == sizing.mergeText
					and v12.alignment == alignment
					and v12.padding == p3
				then
					v13 = v12.reportVersion == reportVersion
				else
					v13 = false
				end
			end

			recordCallbacks(items)

			if v13 and Reconcile.sameContent(v12.items, items) then
				v12.items = items
				v12.width = width
			else
				local v14

				if v13 and not (sizing.mergeText or Reconcile.needsRelayout(v12.items, items)) then
					v14 = Reconcile.rebind(v12.result, items)
				else
					v14 = layout(
						items,
						width,
						{
							HorizontalAlignment = alignment,
							VerticalPadding = p3,
							fitContent = sizing.fit,
							mergeText = sizing.mergeText
						},
						{
							measureText = inputs.latest.measureText,
							tokens = tokens,
							reportedSize = reportedSize
						}
					)

					inputs.emit({ type = "layoutPass" })
					table.clear(sizesByLeafKey)

					for _, fragment in v14.fragments do
						sizesByLeafKey[fragment.leafKey] = fragment.size
					end
				end

				p.sync(toSlots(v14))
				callback({ fit = sizing.fit, width = v14.contentWidth, height = v14.height })
				v12 = {
					items = items,
					result = v14,
					width = width,
					fit = sizing.fit,
					mergeText = sizing.mergeText,
					alignment = alignment,
					padding = p3,
					reportVersion = reportVersion
				}
			end
		end,
		setWidth = setWidth,
		destroy = function()
			for _, v13 in v2 do
				v13()
			end

			table.clear(v2)
		end
	}
end

local function offsetWidth(p) -- 3 equivalent calls inferred from this helper
	local v = uiScale(p)

	if v == 0 then
		return 0
	end

	return p.AbsoluteSize.X / v
end

local function InlineLayoutHost(p)
	local inputs = p.inputs
	local v = Foundation.Hooks.useTokens()
	local ref = React.useRef(nil)
	local v2 = ViewRecyclerReact.useRectPlacement(ref)
	local v3, v4 = React.useBinding({ fit = false, width = 0, height = 0 })
	local ref2 = React.useRef(nil)
	local small = v.Gap.Small

	React.useLayoutEffect(function()
		local layoutController = createLayoutController(inputs, v2, v4)
		ref2.current = layoutController
		local current = ref.current
		local connection = nil

		if current ~= nil then
			local v5 = offsetWidth(current) -- inferred equivalent call
			layoutController.setWidth(v5)

			if v5 == 0 and not (current:IsDescendantOf(game) or inputs.sizing(false).fit) then
				local count = 0
				local heartbeatConnection = nil
				heartbeatConnection = RunService.Heartbeat:Connect(function()
					local v6 = offsetWidth(current) -- inferred equivalent call

					if current:IsDescendantOf(game) then
						count += 1
					end

					if v6 > 0 or count > 60 then
						heartbeatConnection:Disconnect()
						connection = nil
						layoutController.setWidth(v6)
					end
				end)
				connection = heartbeatConnection
			end
		end

		local effect = Signals.createEffect(function(p2)
			layoutController.run(p2, small, v)
		end)
		return function()
			if connection ~= nil then
				connection:Disconnect()
			end

			effect()
			layoutController.destroy()
			ref2.current = nil
		end
	end, { inputs, v2, small, v })

	React.useLayoutEffect(function()
		inputs.emit({ type = "hostRender" })
	end)

	local v5 = React.useCallback(function(p2)
		local current = ref2.current

		if current ~= nil then
			current.setWidth(offsetWidth(p2)) -- inferred equivalent call
		end
	end, {})

	return React.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = v3:map(function(data)
			if data.fit then
				return (UDim2.fromOffset(math.ceil(data.width), data.height))
			end

			return (UDim2.new(1, 0, 0, data.height))
		end),
		ref = ref,
		[React.Change.AbsoluteSize] = v5
	})
end

local memo = React.memo(InlineLayoutHost)

local function poolKind(itemViewType) -- 1 equivalent call inferred from this helper
	return ViewTypes.getName(itemViewType) or "unknown"
end

local function InlineLayout(data)
	local elements = data.elements

	if data.Elements == nil then
		if elements == nil then
			warnOnce("RecycledInlineLayout: InlineLayout has no `elements`, so it shows nothing")
		end
	else
		warnOnce("RecycledInlineLayout: InlineLayout ignores `Elements`, the old InlineLayout's prop; pass `elements`")
	end

	local v = elements or frozen
	local inputs = React.useState(function()
		local signal, setElements = Signals.createSignal(v)
		local signal2, setAlignment = Signals.createSignal(data.HorizontalAlignment)
		local signal3, setPadding = Signals.createSignal(data.VerticalPadding)
		local signal4, setSizing = Signals.createSignal({
			fit = data.width == "fit",
			maxWidth = data.maxWidth,
			mergeText = data.mergeText == true
		}, function(data2, data3): boolean
			return data2.fit == data3.fit and data2.maxWidth == data3.maxWidth and data2.mergeText == data3.mergeText
		end)

		local latest = {
			diagnostics = data.__diagnostics,
			measureText = data.__measureText or measureText
		}
		return {
			elements = signal,
			setElements = setElements,
			alignment = signal2,
			setAlignment = setAlignment,
			padding = signal3,
			setPadding = setPadding,
			sizing = signal4,
			setSizing = setSizing,
			latest = latest,
			emit = function(p)
				local diagnostics = latest.diagnostics

				if diagnostics ~= nil then
					diagnostics(p)
				end
			end
		}
	end)

	inputs.latest.diagnostics = data.__diagnostics
	React.useLayoutEffect(function()
		inputs.latest.measureText = data.__measureText or measureText
		inputs.setAlignment(data.HorizontalAlignment)
		inputs.setPadding(data.VerticalPadding)
		inputs.setSizing({
			fit = data.width == "fit",
			maxWidth = data.maxWidth,
			mergeText = data.mergeText == true
		})
		inputs.setElements(v)
	end)

	local diagnostics = React.useCallback(function(data2)
		if data2.kind == "poolChanged" then
			inputs.emit({
				type = "pool",
				action = data2.action,
				kind = poolKind(data2.itemViewType) -- inferred equivalent call
			})
		end
	end, {})

	local maxPoolSize = data.maxPoolSize or 8

	return (React.useMemo(function()
		return React.createElement(
			ViewRecyclerReact.RecyclingScope,
			{ maxPoolSize = maxPoolSize, diagnostics = diagnostics },
			{
				Host = React.createElement(memo, { inputs = inputs })
			}
		)
	end, { inputs, maxPoolSize, diagnostics }))
end

return InlineLayout
