local parent = script:FindFirstAncestor("RecycledInlineLayout").Parent

local React = require(parent.React)
local ReactIs = require(parent.ReactIs)
local Signals = require(parent.Signals)

local function isBinding(callback) -- 2 equivalent calls inferred from this helper
	return ReactIs.isBinding(callback)
end

local function isSignal(callback): boolean -- 2 equivalent calls inferred from this helper
	return type(callback) == "function"
end

local Reactive = {}
Reactive.isBinding = isBinding
Reactive.isSignal = isSignal

function Reactive.peek(callback)
	if isBinding(callback) then -- inferred equivalent call
		return callback:getValue()
	end

	if isSignal(callback) then -- inferred equivalent call
		return callback(false)
	end

	return callback
end

function Reactive.kindOf(callback): nil | string
	if isBinding(callback) then -- inferred equivalent call
		return "binding"
	end

	if isSignal(callback) then -- inferred equivalent call
		return "signal"
	end

	return nil
end

function Reactive.combine(p: string, items, callback)
	if p == "binding" then
		return React.joinBindings(items):map(callback)
	end

	return Signals.createComputed(function(p2)
		local v = {}

		for k, item in items do
			v[k] = item(p2)
		end

		return callback(v)
	end)
end

return Reactive
