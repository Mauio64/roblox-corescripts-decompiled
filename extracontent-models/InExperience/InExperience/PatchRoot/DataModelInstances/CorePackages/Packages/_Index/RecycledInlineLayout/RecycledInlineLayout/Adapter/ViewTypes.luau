local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local parent = RecycledInlineLayout.Parent

local React = require(parent.React)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local ViewRecyclerReact = require(parent.ViewRecyclerReact)

local ReportSizeContext = require(RecycledInlineLayout.Adapter.ReportSizeContext)
local Reactive = require(RecycledInlineLayout.Utils.Reactive)
require(RecycledInlineLayout.Types)
local pools = require(RecycledInlineLayout.Definitions.pools)
local useTestId = require(RecycledInlineLayout.Utils.useTestId)

local set = {}

local function warnStateBinding(kind: string, k: string) -- 1 equivalent call inferred from this helper
	local formatted = `{kind}.{k}`

	if not set[formatted] then
		set[formatted] = true
		warn(`RecycledInlineLayout: {formatted} is delivered as state, which doesn't follow a Binding; pass a plain value or a Signal`)
	end
end

local function readState(callback, p) -- 2 equivalent calls inferred from this helper
	if Reactive.isBinding(callback) then
		return callback:getValue()
	end

	if Reactive.isSignal(callback) then
		return callback(p)
	end

	return callback
end

local function sameState(p, data): boolean
	if p.specs ~= data.specs then
		return false
	end

	for k, spec in p.specs do
		if
			spec.delivery == "state"
			and not spec.equals(readState(p.props[k], false), readState(data.props[k], false)) -- inferred equivalent call
		then
			return false
		end
	end

	return true
end

local function createWiring(flag: boolean, items)
	local viewProps = {}
	local v = {}
	local v2 = {}
	local v3 = {}
	local setSpanState = nil
	local reportSize = nil
	local v4 = nil
	local v5 = nil

	local function bindingFor(k: string) -- 4 equivalent calls inferred from this helper
		if v[k] == nil then
			local binding, v6 = React.createBinding(nil)
			viewProps[k] = binding
			v[k] = v6
		end

		return v[k]
	end

	local function callbackFor(k: string) -- 2 equivalent calls inferred from this helper
		if viewProps[k] == nil then
			viewProps[k] = function(...)
				local v6 = v3[k]

				if v6 == nil then
					return nil
				end

				return v6(...)
			end
		end
	end

	if items ~= nil then
		for k, item in items do
			if item.delivery == "binding" then
				local _ = bindingFor(k) -- inferred equivalent call
			elseif item.delivery == "callback" then
				callbackFor(k) -- inferred equivalent call
			end
		end
	end

	local function forward(p: string, raw, callback, subscribed: boolean)
		local v6 = v2[p]

		if v6 ~= nil and v6.raw == raw and (v6.subscribed or not subscribed) then
			return
		end

		if v6 ~= nil and v6.disconnect ~= nil then
			v6.disconnect()
		end

		local disconnect = nil

		if Reactive.isBinding(raw) then
			callback(raw:getValue())

			if subscribed then
				disconnect = React.__subscribeToBinding(raw, callback)
			end
		elseif Reactive.isSignal(raw) then
			if subscribed then
				disconnect = Signals.createEffect(function(p2)
					callback(raw(p2))
				end)
			else
				callback(raw(false))
			end
		else
			callback(raw)
		end

		v2[p] = { raw = raw, disconnect = disconnect, subscribed = subscribed }
	end

	local fn = flag and function(vector2: Vector2)
		v5 = vector2

		if reportSize ~= nil then
			reportSize(vector2)
		end
	end or nil

	return {
		viewProps = viewProps,
		assign = function(data, subscribed: boolean)
			local v6 = v4
			v4 = data
			reportSize = data.reportSize

			for k, spec in data.specs do
				local raw = data.props[k]

				if spec.delivery == "binding" then
					forward(k, raw, bindingFor(k), subscribed) -- inferred equivalent call
				elseif spec.delivery == "callback" then
					v3[k] = raw
					callbackFor(k) -- inferred equivalent call
				end
			end

			if items ~= nil then
				for k, item in items do
					if data.specs[k] ~= nil then
						continue
					end

					if item.delivery == "binding" then
						forward(k, nil, bindingFor(k), subscribed) -- inferred equivalent call
					elseif item.delivery == "callback" then
						v3[k] = nil
					end
				end
			end

			if data.rows ~= nil then
				forward("rows", data.rows, bindingFor("rows"), subscribed) -- inferred equivalent call
			end

			if
				data.reportSize ~= nil
				and v5 ~= nil
				and v6 ~= nil
				and v6.reportSize ~= data.reportSize
				and sameState(v6, data)
			then
				data.reportSize(v5)
			end

			local spanState = data.spanState

			if spanState ~= nil then
				local spanState2 = viewProps.spanState

				if spanState2 == nil then
					spanState2 = {}
					viewProps.spanState = spanState2
				end

				for k, v7 in spanState do
					local formatted = `spanState.{k}`
					local v8 = v[formatted]

					if v8 == nil then
						local v9
						v9, v8 = React.createBinding(v7(false))
						spanState2[k] = v9
						v[formatted] = v8
					end

					forward(formatted, v7, v8, subscribed)
				end

				setSpanState = data.setSpanState

				if viewProps.setSpanState == nil then
					function viewProps.setSpanState(p: string, p2)
						if setSpanState ~= nil then
							setSpanState(p, p2)
						end
					end
				end
			end
		end,
		disconnectAll = function()
			reportSize = nil

			if v.testId ~= nil then
				v.testId(nil)
			end

			for _, v6 in v2 do
				if v6.disconnect ~= nil then
					v6.disconnect()
				end
			end

			table.clear(v2)
		end,
		getReporter = function()
			return fn
		end
	}
end

local function isState(specs, k: string): boolean -- 2 equivalent calls inferred from this helper
	local v = specs[k]
	return v ~= nil and v.delivery == "state"
end

local function stateEquals(p, p2): boolean
	if p == nil or p2 == nil or p.values.rowCapacity ~= p2.values.rowCapacity then
		return false
	end

	for k, spec in p.specs do
		if spec.delivery == "state" and not (isState(p2.specs, k) and spec.equals(p.values[k], p2.values[k])) then -- inferred equivalent call
			return false
		end
	end

	for k, spec in p2.specs do
		if spec.delivery == "state" and not isState(p.specs, k) then -- inferred equivalent call
			return false
		end
	end

	return true
end

local function createViewType(view, flag: boolean, specs) -- 2 equivalent calls inferred from this helper
	local v = typeof(view) == "string"

	local function RecycledViewHost(p)
		local itemSignal = p.itemSignal
		local v2 = React.useState(function()
			local wiring = createWiring(flag, specs)

			wiring.assign(itemSignal(false), false)
			return wiring
		end)

		local v3 = React.useMemo(function()
			return Signals.createComputed(function(p2)
				local v3 = itemSignal(p2)
				local values = {}

				for k, spec in v3.specs do
					if spec.delivery ~= "state" then
						continue
					end

					local v4 = v3.props[k]

					if spec.layout == "none" and Reactive.isBinding(v4) then
						warnStateBinding(v3.kind, k) -- inferred equivalent call
					end

					v4 = readState(v4, p2) -- inferred equivalent call
					values[k] = v4
				end

				values.rowCapacity = v3.rowCapacity
				return { specs = v3.specs, values = values }
			end, stateEquals)
		end, { itemSignal })
		local v4 = SignalsReact.useSignalState(v3)

		local v5 = ViewRecyclerReact.useRecyclingAssignment()
		React.useLayoutEffect(function()
			local effect = Signals.createEffect(function(p2)
				if v5(p2) == nil then
					v2.disconnectAll()
				else
					v2.assign(itemSignal(p2), true)
				end
			end)
			return function()
				effect()
				v2.disconnectAll()
			end
		end, { itemSignal, v5 })

		React.useLayoutEffect(function()
			local v6 = itemSignal(false)

			if v6.diagnostics ~= nil then
				v6.diagnostics({ type = "viewRender", kind = v6.kind, key = v6.key })
			end
		end)

		local clone = table.clone(v2.viewProps)

		for k, value in v4.values do
			clone[k] = value
		end

		local ref = React.useRef(nil)

		if v then
			useTestId(clone.testId, { ref })
			clone.testId = nil
			clone.ref = ref
		end

		return React.createElement(ReportSizeContext.Provider, {
			value = v2.getReporter() or false
		}, {
			View = React.createElement(view, clone)
		})
	end

	return ViewRecyclerReact.createRecyclableView(RecycledViewHost)
end

local object = setmetatable({}, { __mode = "k" })
local object2 = setmetatable({}, { __mode = "k" })
local ViewTypes = {}

function ViewTypes.getViewType(data)
	local v = if data.pool == nil then data else data.pool
	local viewType = object[v]

	if viewType ~= nil then
		return viewType
	end

	local v2

	if data.pool ~= nil then
		v2 = pools.get(data.pool)
	end

	if v2 == nil then
		viewType = createViewType(data.view, data.measure ~= nil and data.split == nil) -- inferred equivalent call
		object2[viewType] = data.name
	else
		viewType = createViewType(v2.view, v2.atomic, v2.specs) -- inferred equivalent call
		object2[viewType] = table.concat(v2.names, "+")
	end

	object[v] = viewType

	return viewType
end

function ViewTypes.getName(p)
	return object2[p]
end

return ViewTypes
